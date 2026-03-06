# WestMarket 🛒

Marketplace pour les produits locaux d'Afrique de l'Ouest.

## Fonctionnalités

- 🏪 **Boutiques** : Créez votre boutique et vendez vos produits locaux
- 🛍️ **Produits** : Ajoutez des fruits, légumes, artisanat, tissus...
- 🌍 **Multi-pays** : Burkina Faso, Côte d'Ivoire, Mali, Niger...
- 💰 **Paiement** : Paiement à la livraison (Cash on Delivery)
- 📱 **Mobile First** : Conception adaptée aux mobiles

## Installation

```bash
# Installer les dépendances
mix deps.get

# Créer la base de données et charger les données
mix ecto.setup

# Lancer le serveur
mix phx.server
```

L'application sera disponible sur [http://localhost:4000](http://localhost:4000)

## Comptes de test

| Rôle | Email | Mot de passe |
|------|-------|--------------|
| Admin | admin@westmarket.com | admin123 |
| Vendeur | seller@westmarket.com | seller123 |

## Structure du projet

```
lib/
├── west_market/
│   ├── accounts.ex          # Gestion des utilisateurs
│   ├── accounts/user.ex     # Schéma User
│   ├── market.ex            # Gestion du marché
│   └── market/
│       ├── category.ex      # Catégories
│       ├── shop.ex          # Boutiques
│       ├── product.ex       # Produits
│       ├── order.ex         # Commandes
│       └── order_item.ex    # Articles commandés
└── west_market_web/
    └── live/
        ├── home_live.ex     # Page d'accueil
        └── home_live.html.heex
```

## Technologies

- **Backend** : Elixir / Phoenix 1.8
- **Base de données** : SQLite (Ecto)
- **Frontend** : LiveView / TailwindCSS
- **Auth** : Pbkdf2

## Licence

MIT
