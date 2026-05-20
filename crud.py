import mysql.connector

conn = mysql.connector.connect(
    host="mysql_server",
    user="root",
    password="root_password_fst",
    database="universite"
)

cursor = conn.cursor()

# CREATE
def ajouter_etudiant(nom, prenom, email):
    cursor.execute("INSERT INTO etudiants (nom, prenom, email) VALUES (%s, %s, %s)", (nom, prenom, email))
    conn.commit()
    print("Etudiant ajouté!")

# READ
def lire_etudiants():
    cursor.execute("SELECT * FROM etudiants")
    for row in cursor.fetchall():
        print(row)

# UPDATE
def modifier_etudiant(id, nouveau_nom):
    cursor.execute("UPDATE etudiants SET nom=%s WHERE id=%s", (nouveau_nom, id))
    conn.commit()
    print("Etudiant modifié!")

# DELETE
def supprimer_etudiant(id):
    cursor.execute("DELETE FROM etudiants WHERE id=%s", (id,))
    conn.commit()
    print("Etudiant supprimé!")

print("Liste des etudiants:")
lire_etudiants()