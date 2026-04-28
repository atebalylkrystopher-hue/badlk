# BADLK 🇨🇲
**Plateforme de petites annonces — Cameroun**  
Paiement Mobile Money intégré (MTN MoMo & Orange Money) · PostgreSQL ready

---

## 🚀 Déploiement en 1 commande

```bash
bash deploy.sh
```
Le script te guide pour choisir entre **Railway**, **Render** ou **Fly.io**, pousse ton code sur GitHub et affiche les instructions personnalisées avec ta clé JWT générée automatiquement.

---

## 💻 Développement local

```bash
# Avec Docker
docker-compose up --build
# → http://localhost:4000

# Sans Docker (SQLite local)
cd backend && npm install && node server.js
# → http://localhost:4000
```

---

## 🗄️ Base de données

| Environnement | Base | Persistence |
|---|---|---|
| Local / Docker | SQLite (auto) | Fichier local |
| Railway | PostgreSQL | ✅ Permanente |
| Render | PostgreSQL | ✅ Permanente |
| Fly.io | PostgreSQL | ✅ Permanente |

Le code détecte automatiquement SQLite ou PostgreSQL via `DATABASE_URL`.

---

## 🔑 Variables d'environnement

| Variable | Défaut | Description |
|---|---|---|
| `PORT` | `4000` | Port serveur |
| `NODE_ENV` | `development` | `production` en ligne |
| `JWT_SECRET` | *(dev only)* | **Changer en production** |
| `DATABASE_URL` | `sqlite:./badlk.db` | URL PostgreSQL ou SQLite |
| `MTN_API_KEY` | `sandbox_key` | Clé MTN MoMo |
| `ORANGE_API_KEY` | `sandbox_key` | Clé Orange Money |

---

## 📡 API

```
POST   /api/auth/register
POST   /api/auth/login

GET    /api/ads?q=&category=
POST   /api/ads                  (auth)
GET    /api/ads/:id
POST   /api/ads/:id/report
DELETE /api/ads/:id              (auth + owner)

POST   /api/payments/mobile
POST   /api/payments/mtn
POST   /api/payments/orange
POST   /api/payments/webhook
```
