import streamlit as st
import oracledb
import pandas as pd
import plotly.express as px
from datetime import datetime


def get_db_connection():
    """Stabilirea conexiunii cu Oracle XE pe localhost conform cerinței."""
    try:
        conn = oracledb.connect(
            user="C##VALI", 
            password="admin",
            dsn="localhost:1521/XE"
        )
        return conn
    except Exception as e:
        st.error(f"❌ Eroare Conexiune: {e}")
        return None


def execute_query(query, params=None):
    """Execută un query și returnează un DataFrame (SELECT) sau succes (DML)."""
    conn = get_db_connection()
    if not conn:
        return None
    try:
        cursor = conn.cursor()
        if params:
            cursor.execute(query, params)
        else:
            cursor.execute(query)
        
        if query.strip().upper().startswith("SELECT"):
            columns = [col[0] for col in cursor.description]
            data = cursor.fetchall()
            return pd.DataFrame(data, columns=columns)
        else:
            conn.commit()
            return True
    except Exception as e:
        st.error(f"⚠️ Eroare SQL: {e}")
        return None
    finally:
        conn.close()

# ==========================================
# 3. INTERFATA GRAFICA
# ==========================================
st.set_page_config(page_title="Proiect BD - Bibliotecă", layout="wide")

st.sidebar.title("📚 Gestiune Bibliotecă")
st.sidebar.subheader("Cîrstea Constantin-Valentin")
st.sidebar.markdown("---")

menu = [
    "🏠 Pagina Principală",
    "📋 a) Listare & Sortare Dinamică",
    "📝 b) Modificare Date",
    "🔍 c) Cerere Complexă",
    "📊 d) Statistici (Group By & Having)",
    "⚠️ e) Ștergere Cascade",
    "🖼️ f) Vizualizări"
]
choice = st.sidebar.radio("Navigare Capitolul III", menu)

list_tabele = ["CARTE", "CITITOR", "BIBLIOTECAR", "EDITURA", "DISTRIBUITOR", "AUTOR", "EXEMPLAR", "IMPRUMUT"]

# --- HOME ---
if choice == "🏠 Pagina Principală":
    st.title("Sistem de Gestiune a unei Biblioteci")
    st.markdown("""
    Implementarea capitolului III al proiectului de baze de date.

    """)
    st.image("https://images.unsplash.com/photo-1507842217343-583bb7270b66?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80")

# --- CERINȚA (a) ---
elif choice == "📋 a) Listare & Sortare Dinamică":
    st.header("a) Listare conținut cu posibilitatea de sortare")
    tabel_ales = st.selectbox("Selectați tabelul:", list_tabele)
    df = execute_query(f"SELECT * FROM {tabel_ales}")
    if df is not None:
        col1, col2 = st.columns([3, 1])
        with col2:
            sort_by = st.selectbox("Sortează după:", df.columns)
            order = st.radio("Ordine:", ["Ascendent", "Descendent"])
        df_final = df.sort_values(by=sort_by, ascending=(order == "Ascendent"))
        with col1: st.dataframe(df_final, use_container_width=True)

# --- CERINȚA (b) - MODIFICARE/ȘTERGERE UNIVERSALĂ ---
elif choice == "📝 b) Modificare Date":
    st.header("b) Modificare sau Ștergere înregistrare")
    t_mod = st.selectbox("Alege tabelul:", list_tabele)
    df_actual = execute_query(f"SELECT * FROM {t_mod}")
    st.dataframe(df_actual, use_container_width=True)
    
    col_pk = df_actual.columns[0] # Identificăm prima coloană ca Primary Key
    
    op_type = st.radio("Tip acțiune:", ["Modifică", "Șterge"], horizontal=True)
    id_val = st.number_input(f"Introdu {col_pk}:", min_value=1)

    if op_type == "Modifică":
        col_edit = st.selectbox("Coloana de modificat:", df_actual.columns[1:])
        val_noua = st.text_input("Noua valoare:")
        if st.button("Execută Update"):
            if execute_query(f"UPDATE {t_mod} SET {col_edit} = :1 WHERE {col_pk} = :2", (val_noua, id_val)):
                st.success("Actualizare reușită!")
                st.rerun()
    else:
        if st.button("Confirmă Ștergerea"):
            if execute_query(f"DELETE FROM {t_mod} WHERE {col_pk} = :1", (id_val,)):
                st.warning("Înregistrare ștearsă!")
                st.rerun()

# --- CERINȚA (c) ---
elif choice == "🔍 c) Cerere Complexă":
    st.header("c) Cerere complexă (3 tabele)")
    query_c = "SELECT C.titlu, E.nume_editura, D.nume AS distribuitor FROM CARTE C JOIN EDITURA E ON C.editura_id = E.editura_id JOIN DISTRIBUITOR D ON C.distribuitor_id = D.distribuitor_id WHERE C.an_aparitie > 1900 AND E.adresa LIKE '%Bucuresti%'"
    st.code(query_c, language="sql")
    st.table(execute_query(query_c))

# --- CERINȚA (d) ---
elif choice == "📊 d) Statistici (Group By & Having)":
    st.header("d) Funcții grup și clauza HAVING")
    
    query_d = """
    SELECT gen_literar, COUNT(*) as nr_carti, AVG(nr_pagini) as medie_pagini
    FROM CARTE
    GROUP BY gen_literar
    HAVING COUNT(*) >= 1
    ORDER BY nr_carti DESC
    """
    st.code(query_d, language="sql")
    df_d = execute_query(query_d)
    
    if df_d is not None:
        c1, c2 = st.columns(2)
        with c1:
            st.dataframe(df_d)
        with c2:
            fig = px.bar(df_d, x='GEN_LITERAR', y='NR_CARTI', color='GEN_LITERAR', title="Cărți pe Gen")
            st.plotly_chart(fig, use_container_width=True)


# --- CERINȚA (e) - ȘTERGERE CASCADE (ÎNAINTE/DUPĂ) ---
elif choice == "⚠️ e) Ștergere Cascade":
    st.header("e) Demonstrare ON DELETE CASCADE")
    st.info("Explicație: Ștergerea din EXEMPLAR va elimina automat rândurile din IMPRUMUT.")
    
    # Afișăm tabelul complet pentru a alege ID-ul
    st.subheader("Situația curentă a tabelelor:")
    c_e, c_i = st.columns(2)
    with c_e: st.write("Tabel EXEMPLAR"); st.dataframe(execute_query("SELECT * FROM EXEMPLAR"))
    with c_i: st.write("Tabel IMPRUMUT"); st.dataframe(execute_query("SELECT * FROM IMPRUMUT"))

    id_casc = st.number_input("Introdu ID Exemplar de șters:", min_value=1, step=1)
    
    if st.button("🚀 Execută Ștergerea"):
        # AFISARE INAINTE
        st.subheader("1. Inregistrarea identificată pentru ștergere:")
        st.dataframe(execute_query(f"SELECT * FROM EXEMPLAR WHERE exemplar_id = {id_casc}"))
        
        # EXECUȚIE
        execute_query(f"DELETE FROM EXEMPLAR WHERE exemplar_id = {id_casc}")
        st.divider()
        
        # AFISARE DUPĂ
        st.subheader("2. Verificare post-ștergere (Integritate Cascade):")
        res_ex = execute_query(f"SELECT * FROM EXEMPLAR WHERE exemplar_id = {id_casc}")
        res_im = execute_query(f"SELECT * FROM IMPRUMUT WHERE exemplar_id = {id_casc}")
        
        c_a1, c_a2 = st.columns(2)
        with c_a1:
            st.write("Tabel EXEMPLAR"); 
            if res_ex.empty: st.error("❌ Înregistrarea a fost ștearsă.")
        with c_a2:
            st.write("Tabel IMPRUMUT"); 
            if res_im.empty: st.error("❌ Rândurile dependente au fost eliminate automat!")

# --- CERINȚA (f) - VIZUALIZĂRI CU VIEW ---
elif choice == "🖼️ f) Vizualizări":
    st.header("f) Vizualizări create ca obiecte VIEW în Oracle")
    
    # Asigurăm existența View-urilor în baza de date
    execute_query("CREATE OR REPLACE VIEW V_DETALII_CARTI AS SELECT C.titlu, E.nume_editura FROM CARTE C JOIN EDITURA E ON C.editura_id = E.editura_id")
    execute_query("""
    CREATE OR REPLACE VIEW V_SITUATIE_COMPLETA AS 
    SELECT 
        CI.nume, 
        CI.prenume, 
        COUNT(*) AS total_imprumuturi
    FROM CITITOR CI
    JOIN IMPRUMUT I ON CI.cititor_id = I.cititor_id
    JOIN EXEMPLAR E ON I.exemplar_id = E.exemplar_id
    GROUP BY CI.nume, CI.prenume
""")

    v_choice = st.selectbox("Alege Vizualizarea:", ["V_DETALII_CARTI", "V_SITUATIE_COMPLETA"])
    st.code(f"SELECT * FROM {v_choice}", language="sql")
    st.dataframe(execute_query(f"SELECT * FROM {v_choice}"), use_container_width=True)