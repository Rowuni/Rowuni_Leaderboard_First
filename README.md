# Rowuni Leaderboard First

> Un système de classement interactif et en temps réel pour suivre les firsts sur mon stream (Rowuni sur Twitch)

[![Status](https://img.shields.io/badge/status-active-success.svg)]()
[![Python](https://img.shields.io/badge/python-3.11+-blue.svg)](https://www.python.org/)
[![License](https://img.shields.io/badge/license-All%20Rights%20Reserved-red.svg)]()



## À propos

**Ce classement des firsts** est un système de classement développé pour mon stream. Il permet de suivre en temps réel qui obtient le "first" sur le stream, et ainsi l'afficher sur le stream starting.

## 🛠️ Technologies

- **Frontend** :
  - HTML5
  - CSS3 (avec animations)
  - JavaScript (Vanilla JS)

- **Backend** :
  - Python 3.11+
  - Module `http.server` (serveur HTTP)
  - Module `requests` (pour les scripts)

- **Stockage** :
  - JSON (fichier local)

## 📦 Installation

1. **Cloner le projet** (si vous avez la permission de l'auteur)
   ```bash
   git clone https://github.com/Rowuni/Rowuni_Leaderboard_First.git
   cd Rowuni_Leaderboard_First
   ```

2. **Installer les dépendances Python**
   ```bash
   pip install requests
   ```

3. **Lancer le serveur**
   ```bash
   python server.py
   ```

4. **Accéder à l'interface web**
   - Le serveur démarre automatiquement sur `http://localhost:8080`
   - Votre navigateur devrait s'ouvrir automatiquement

5. **Afficher le leaderboard dans Streamlabs ou OBS** 
   - Ajouter une source "widget personnalisé"
   - Entrer dans l'URL http://localhost:8080

<br>

**Ce projet étant destiné au stream de Rowuni, le fichier `leaderboard_data.json` contient les données du classement des firsts de Rowuni. Si vous avez le droit et souhaitez utiliser ce projet pour votre propre stream, vous devrez réinitialiser ou modifier ce fichier en conséquence.**


##  Utilisation

### Lancer le serveur

```bash
python server.py
```

Le serveur démarre sur le port 8080 et ouvre automatiquement l'interface dans votre navigateur.

### Ajouter un "first"

**Méthode 1 : Via le script batch (Windows)**
```bash
add_first.bat <username> 
```

**Méthode 2 : Via le script Python**
```bash
python add_first.py <username>
```

**Méthode 3 : Via l'API**
```bash
curl "http://localhost:8080/add-first-simple?username=NomUtilisateur"
```

## 📁 Structure du projet

```
Rowuni_Leaderboard_First/
├── index.html              # Interface web principale
├── styles.css              # Styles et animations
├── main.js                 # Logique frontend et communication API
├── server.py               # Serveur HTTP et API REST
├── leaderboard_data.json   # Base de données (génération automatique)
├── add_first.py            # Script Python pour ajouter des firsts
├── add_first.bat           # Script batch (Windows) pour ajouter des firsts
├── commandes.md            # Documentation des commandes
└── README.md               # Ce fichier
```

## 🔌 API

Le serveur expose plusieurs endpoints :

### `GET /leaderboard`
Récupère les données du classement complet.

**Réponse** :
```json
{
  "leaderboard": [...],
  "metadata": {
    "lastUpdated": "2025-09-13T12:00:00.000Z",
    "totalUsers": 10,
    "totalFirsts": 50
  }
}
```

### `GET /add-first-simple`
Ajoute un "first" à un utilisateur.

**Paramètres** :
- `username` (string, requis) : Nom d'utilisateur

**Exemple** :
```
GET /add-first-simple?username=<username>
```

### `POST /set-user-count`
Corrige manuellement le nombre de firsts d'un utilisateur (utilisé par `firstsLeaderboard.setUserCount()` dans la console du widget).

**Corps de la requête** :
```json
{ "username": "<username>", "count": 5 }
```
Un `count` à 0 ou négatif supprime l'utilisateur du classement.

### `POST /remove-user`
Supprime un utilisateur du classement (utilisé par `firstsLeaderboard.removeUser()` dans la console du widget).

**Corps de la requête** :
```json
{ "username": "<username>" }
```

## 👥 Contributeurs

- **Rowuni** - *Créateur et développeur principal*

## 📄 Licence

**Copyright © 2026 Rowuni. Tous droits réservés.**

Ce projet et son code source sont la propriété exclusive de Rowuni. Bien que le code soit accessible publiquement à des fins de consultation et d'apprentissage, **toute utilisation, reproduction, modification, distribution ou exploitation commerciale est strictement interdite sans l'autorisation écrite préalable de l'auteur.**

**Toute infraction à ces termes peut entraîner des poursuites légales.**

### Restrictions

❌ **INTERDIT** :
- Copier, modifier ou distribuer le code
- Utiliser le code dans vos propres projets
- Créer des œuvres dérivées
- Utiliser le code à des fins commerciales
- Retirer ou modifier les mentions de copyright

✅ **AUTORISÉ** (uniquement à des fins éducatives personnelles) :
- Consulter le code source
- Étudier l'implémentation
- S'inspirer des concepts (sans copier le code)

---

<div align="center">

[Twitch](https://twitch.tv/rowuni) · [GitHub](https://github.com/Rowuni)

*Pour toute question ou demande d'autorisation, n'hésitez pas à me contacter à contactrowuni@gmail.com*

</div>
