# CampusEats

A food delivery platform built with ASP.NET Core and Razor Pages, similar to Foodora, featuring three user types: customers, couriers, and administrators.

## 🚀 Quick Deployment

### Prerequisites
- [Docker](https://www.docker.com/get-started) installed
- [Docker Compose](https://docs.docker.com/compose/install/) installed

### Running the Application

1. **Clone the repository**
   ```bash
   git clone https://github.com/VegarHauge/CampusEats.git
   cd CampusEats
   ```

2. **Start with Docker Compose**
```bash
   docker-compose up -d
   ```

3. **Access the application**
   - Open your browser and go to: **http://localhost:5268**
   - The database will be automatically created and seeded with test data

### Stopping the Application
```bash
docker-compose down
```

### Development Setup
If you want to run without Docker:
1. Install [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0)
2. Configure `appsettings.json` (use `appsettings.example.json` as template)
3. Run: `dotnet run`

## 🔧 Configuration

For production deployment, update the following in `appsettings.json`:
- **Stripe API keys** for payment processing
- **SMTP settings** for email notifications
- **Facebook OAuth credentials** for social login

See `appsettings.example.json` for the configuration template.

# Background
This project is made for the course DAT240 at UiS.

The project is a foodora like website, where you three main types of users
- customer
- courier
- admin

## customer
browses foods
adds food to cart
orders food
pays for food

## courier
browses order
accepts an order
marks orders as picked up
marks orders as delivered
has a view of orders delivered and earnings

# admin
Crud operations.


# Users
Customer login:
Email: john.doe@example.com 
Password: Customer123

Email: jane.smith@example.com
password: Customer123

Courier login:
Email: courier1@example.com 
Password: Courier123

Email: courier2@example.com
Password: Courier123

Admin login:
Email: admin@example.com
Password: Admin123

Email: admin2@example.com
Password: Admin2123


