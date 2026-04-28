#!/bin/bash
# ═══════════════════════════════════════════════════════════════════
#  BADLK — Script de déploiement automatique v2 (PostgreSQL)
#  Usage : bash deploy.sh
# ═══════════════════════════════════════════════════════════════════

set -e

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
BLUE='\033[0;34m'; CYAN='\033[0;36m'; NC='\033[0m'

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║    BADLK — Déploiement automatique v2        ║${NC}"
echo -e "${BLUE}║    PostgreSQL · Node.js · Mobile Money       ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════╝${NC}"
echo ""

# ── Vérifications ────────────────────────────────────────────────────
echo -e "${YELLOW}[1/4] Vérification des outils...${NC}"
command -v git  >/dev/null 2>&1 || { echo -e "${RED}❌ git non installé${NC}"; exit 1; }
command -v node >/dev/null 2>&1 || { echo -e "${RED}❌ Node.js non installé${NC}"; exit 1; }
echo -e "${GREEN}✅ git $(git --version | cut -d' ' -f3) — Node.js $(node -v)${NC}"

# ── Git push ─────────────────────────────────────────────────────────
echo ""
echo -e "${YELLOW}[2/4] Push sur GitHub...${NC}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

GITHUB_USER="atebalylkrystopher-hue"
REPO_URL="https://github.com/${GITHUB_USER}/badlk.git"

git init -q
git add .
git commit -q -m "🚀 BADLK v2 — PostgreSQL ready" 2>/dev/null || git commit -q --amend --no-edit
git branch -M main 2>/dev/null || true
git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"

echo -e "  📤 Push vers ${BLUE}${REPO_URL}${NC}"
echo -e "  ${YELLOW}💡 Si demandé : utilise ton Personal Access Token GitHub${NC}"
echo -e "     Crée-en un ici : ${BLUE}https://github.com/settings/tokens/new${NC} (coche 'repo')"
echo ""
git push -u origin main --force
echo -e "${GREEN}✅ Code poussé sur GitHub !${NC}"

# ── Choix plateforme ─────────────────────────────────────────────────
echo ""
echo -e "${YELLOW}[3/4] Choix de la plateforme d'hébergement...${NC}"
echo ""
echo -e "  ${CYAN}1)${NC} Railway  — 5\$/mois de crédit gratuit, PostgreSQL inclus"
echo -e "  ${CYAN}2)${NC} Render   — PostgreSQL gratuit, très fiable"
echo -e "  ${CYAN}3)${NC} Fly.io   — Le plus puissant, volumes persistants gratuits"
echo ""
read -p "  Ton choix (1/2/3) : " CHOICE

case $CHOICE in

  1) # ── RAILWAY ─────────────────────────────────────────────────────
    echo ""
    echo -e "${CYAN}═══ DÉPLOIEMENT RAILWAY ════════════════════════════════${NC}"
    echo ""
    echo -e "  1. Va sur ${BLUE}https://railway.app/new${NC}"
    echo -e "     → ${GREEN}Deploy from GitHub repo${NC}"
    echo -e "     → Sélectionne ${GREEN}${GITHUB_USER}/badlk${NC}"
    echo ""
    echo -e "  2. ${YELLOW}Settings → Root Directory${NC} → tape : ${GREEN}backend${NC}"
    echo ""
    echo -e "  3. ${YELLOW}Ajoute une base PostgreSQL :${NC}"
    echo -e "     → Dans ton projet Railway, clique ${GREEN}+ New${NC}"
    echo -e "     → Choisis ${GREEN}Database → PostgreSQL${NC}"
    echo -e "     → Railway crée la DB et génère automatiquement ${GREEN}DATABASE_URL${NC}"
    echo ""
    echo -e "  4. ${YELLOW}Variables → Add Variable :${NC}"
    echo ""
    JWT=$(openssl rand -hex 32 2>/dev/null || cat /proc/sys/kernel/random/uuid 2>/dev/null || echo "badlk_prod_$(date +%s)_secret")
    echo -e "     ${GREEN}JWT_SECRET${NC}   = ${JWT}"
    echo -e "     ${GREEN}NODE_ENV${NC}     = production"
    echo -e "     ${GREEN}PORT${NC}         = 4000"
    echo -e "     (DATABASE_URL est auto-injectée par Railway depuis la DB PostgreSQL)"
    echo ""
    echo -e "  5. Clique ${GREEN}Deploy${NC} ✨"
    echo ""
    echo -e "  6. ${YELLOW}Settings → Domains → Generate Domain${NC}"
    echo -e "     → Ton site live sur ${BLUE}https://badlk-xxx.up.railway.app${NC}"
    ;;

  2) # ── RENDER ──────────────────────────────────────────────────────
    echo ""
    echo -e "${CYAN}═══ DÉPLOIEMENT RENDER ═════════════════════════════════${NC}"
    echo ""
    echo -e "  ${GREEN}Option automatique (render.yaml déjà configuré) :${NC}"
    echo ""
    echo -e "  1. Va sur ${BLUE}https://dashboard.render.com/select-repo${NC}"
    echo -e "     → Connecte GitHub → sélectionne ${GREEN}${GITHUB_USER}/badlk${NC}"
    echo -e "     → Render détecte ${GREEN}render.yaml${NC} automatiquement ✨"
    echo -e "     → Il crée : le Web Service + la base PostgreSQL gratuite"
    echo ""
    echo -e "  2. Clique ${GREEN}Apply${NC}"
    echo ""
    JWT=$(openssl rand -hex 32 2>/dev/null || echo "badlk_prod_$(date +%s)_secret")
    echo -e "  3. Dans ${YELLOW}Environment → Add Variable :${NC}"
    echo -e "     ${GREEN}JWT_SECRET${NC} = ${JWT}"
    echo ""
    echo -e "  4. Ton site sera live sur ${BLUE}https://badlk.onrender.com${NC}"
    echo ""
    echo -e "  ${YELLOW}⚠️  Note :${NC} Sur le plan gratuit Render, le serveur dort"
    echo -e "       après 15 min d'inactivité (redémarre en ~30 secondes)."
    ;;

  3) # ── FLY.IO ──────────────────────────────────────────────────────
    echo ""
    echo -e "${CYAN}═══ DÉPLOIEMENT FLY.IO ═════════════════════════════════${NC}"
    echo ""
    echo -e "  1. Installe flyctl :"
    echo -e "     ${GREEN}curl -L https://fly.io/install.sh | sh${NC}"
    echo ""
    echo -e "  2. Connecte-toi :"
    echo -e "     ${GREEN}fly auth login${NC}"
    echo ""
    echo -e "  3. Dans le dossier backend/ :"
    echo -e "     ${GREEN}cd backend${NC}"
    echo -e "     ${GREEN}fly launch --name badlk --region cdg${NC}  (cdg = Paris, proche Cameroun)"
    echo ""
    echo -e "  4. Crée une base PostgreSQL :"
    echo -e "     ${GREEN}fly postgres create --name badlk-db${NC}"
    echo -e "     ${GREEN}fly postgres attach --app badlk badlk-db${NC}"
    echo -e "     (DATABASE_URL est auto-injectée)"
    echo ""
    JWT=$(openssl rand -hex 32 2>/dev/null || echo "badlk_prod_$(date +%s)_secret")
    echo -e "  5. Ajoute les secrets :"
    echo -e "     ${GREEN}fly secrets set JWT_SECRET=${JWT} NODE_ENV=production${NC}"
    echo ""
    echo -e "  6. Déploie :"
    echo -e "     ${GREEN}fly deploy${NC}"
    echo -e "     → Ton site live sur ${BLUE}https://badlk.fly.dev${NC}"
    ;;

  *)
    echo -e "${RED}Choix invalide${NC}"; exit 1 ;;
esac

# ── Résumé final ─────────────────────────────────────────────────────
echo ""
echo -e "${YELLOW}[4/4] Résumé${NC}"
echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅ Code pushé : github.com/${GITHUB_USER}/badlk         ║${NC}"
echo -e "${GREEN}║  🗄️  Base : PostgreSQL (données persistantes)             ║${NC}"
echo -e "${GREEN}║  🚀 Suis les instructions ci-dessus pour finaliser       ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "  Docs : ${BLUE}https://docs.railway.app${NC} · ${BLUE}https://render.com/docs${NC} · ${BLUE}https://fly.io/docs${NC}"
echo ""
