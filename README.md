# 🏥 Medical Center Management System

A complete, production-ready full-stack medical rehabilitation center management system built with **React, TypeScript, Node.js, Express, and PostgreSQL**.

## ✨ Features

### 🎯 Core Features
- **Patient Management**: Register, manage patient profiles and medical history
- **Appointment System**: Book, view, and manage appointments with status tracking
- **Service Management**: Define and manage medical services and treatments
- **Contact Form Management**: Track and manage patient inquiries
- **Staff Management**: Manage therapists and medical staff
- **Role-Based Access**: Admin, Manager, Therapist, and Patient roles

### 👨‍💼 Admin Dashboard
- **Dashboard Overview**: Statistics, upcoming appointments, and quick actions
- **Appointment Management**: View all appointments, update status, filter by status
- **User Management**: View all users with roles and manage accounts
- **Service Management**: Create, edit, and delete medical services
- **Contact Form Tracking**: Manage patient inquiries with status updates
- **Analytics**: View appointment statistics and system metrics
- **Dark Mode**: Full dark/light mode support
- **Responsive Design**: Works perfectly on desktop, tablet, and mobile

### 🌐 Public Website
- **Home Page**: Hero section, featured services, testimonials
- **Services Page**: Browse all available medical services
- **Contact Page**: Submit inquiries directly from the website
- **Responsive Design**: Mobile-optimized interface

### 🔐 Security
- **JWT Authentication**: Secure token-based authentication
- **Role-Based Access Control (RBAC)**: Fine-grained permission management
- **Password Hashing**: Bcryptjs for secure password storage
- **Input Validation**: Zod schemas for all API inputs
- **Rate Limiting**: Prevent API abuse with rate limiting
- **Security Headers**: Helmet.js for additional security
- **Error Handling**: Comprehensive error handling throughout

## 🚀 Quick Start

### Prerequisites
- Node.js 20+ or Docker & Docker Compose
- PostgreSQL 12+ (or use Docker)

### Local Development

```bash
# Backend Setup
cd backend
npm install
cp .env.example .env
npm run db:push
npm run db:seed
npm run dev

# Frontend Setup (in new terminal)
npm install
npm run dev
```

### Docker Setup

```bash
docker-compose up -d
docker exec medical_backend npm run db:seed
```

Visit:
- Frontend: `http://localhost:5173`
- Admin: `http://localhost:5173/admin/login`
- Backend API: `http://localhost:3000/api`

## 🔑 Test Credentials

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@medical.com | Admin123! |
| Manager | manager@medical.com | Manager123! |
| Therapist | therapist1@medical.com | Therapist123! |
| Patient | patient1@medical.com | Patient123! |

## 📁 Project Structure

```
medical-website/
├── backend/                    # Node.js + Express Backend
│   ├── src/
│   │   ├── controllers/       # HTTP handlers
│   │   ├── services/          # Business logic
│   │   ├── repositories/      # Data layer
│   │   ├── routes/            # API endpoints
│   │   ├── middlewares/       # Auth, logging, errors
│   │   ├── validations/       # Input schemas (Zod)
│   │   └── index.ts           # Server entry point
│   ├── prisma/
│   │   ├── schema.prisma      # Database schema
│   │   └── seed.ts            # Test data
│   ├── docs/                  # API documentation
│   └── Dockerfile
│
├── src/                        # React + TypeScript Frontend
│   ├── admin/                 # Admin dashboard
│   │   ├── pages/            # Dashboard pages
│   │   └── components/       # Dashboard components
│   ├── components/           # Shared components
│   ├── pages/               # Public pages
│   ├── store/               # Zustand state management
│   ├── lib/                 # API client & utilities
│   ├── types/               # TypeScript types
│   └── App.tsx              # Main app
│
├── docker-compose.yml        # Docker services
└── package.json              # Dependencies
```

## 📚 API Endpoints

### Authentication
```
POST   /api/auth/register              - Register new user
POST   /api/auth/login                 - Login user
POST   /api/auth/change-password       - Change password
```

### Appointments
```
GET    /api/appointments/my-appointments    - Get user's appointments
GET    /api/appointments/upcoming           - Get upcoming appointments
GET    /api/appointments                    - Get all appointments (paginated)
POST   /api/appointments                    - Create appointment
GET    /api/appointments/:id                - Get appointment details
PUT    /api/appointments/:id                - Update appointment
DELETE /api/appointments/:id                - Delete appointment
```

### Users
```
GET    /api/users/me                    - Get current user
PUT    /api/users/me                    - Update current user
GET    /api/users/therapists            - Get all therapists
GET    /api/users                       - Get all users (admin/manager)
GET    /api/users/:id                   - Get user details
PUT    /api/users/:id                   - Update user
DELETE /api/users/:id                   - Delete user
```

### Services
```
GET    /api/services                    - Get all services (paginated)
GET    /api/services/active             - Get active services
POST   /api/services                    - Create service (admin/manager)
GET    /api/services/:id                - Get service details
PUT    /api/services/:id                - Update service (admin/manager)
DELETE /api/services/:id                - Delete service (admin)
```

### Contact Forms
```
POST   /api/contact/submit              - Submit contact form
GET    /api/contact                     - Get submissions (admin/manager)
GET    /api/contact/:id                 - Get submission details
PUT    /api/contact/:id                 - Update submission status
GET    /api/contact/statistics          - Get submission statistics
```

See `backend/docs/API.md` for complete documentation with examples.

## 🛠️ Available Commands

### Backend
```bash
npm run dev              # Start development server
npm run build            # Build TypeScript
npm run db:push          # Sync schema to database
npm run db:migrate       # Run migrations
npm run db:seed          # Seed test data
npm run test             # Run tests
npm run lint             # Lint code
```

### Frontend
```bash
npm run dev              # Start dev server
npm run build            # Build for production
npm run lint             # Lint code
npm run typecheck        # Type check
npm run preview          # Preview build
```

## 🏗️ Technology Stack

### Backend
- **Node.js**: Runtime environment
- **Express.js**: Web framework
- **TypeScript**: Type safety
- **PostgreSQL**: Database
- **Prisma**: ORM
- **JWT**: Authentication
- **Bcryptjs**: Password hashing
- **Zod**: Input validation
- **Winston**: Logging
- **Helmet**: Security

### Frontend
- **React**: UI framework
- **TypeScript**: Type safety
- **React Router**: Navigation
- **Tailwind CSS**: Styling
- **Zustand**: State management
- **Axios**: HTTP client
- **Lucide React**: Icons

## 📊 Database Schema

### Models
- **User**: Patients, admins, therapists, managers
- **Service**: Medical services offered
- **Appointment**: Booking system
- **MedicalHistory**: Patient health records
- **ContactFormSubmission**: Inquiry tracking
- **Testimonial**: Patient reviews
- **Prescription**: Treatment plans
- **ActivityLog**: Audit trail
- **SystemSettings**: System configuration

## 🔄 Admin Dashboard Pages

1. **Dashboard**: Overview with statistics
2. **Appointments**: Manage appointments with status updates
3. **Users**: View and manage system users
4. **Services**: CRUD operations for medical services
5. **Contact Forms**: Track and manage inquiries
6. **Settings** (optional): System configuration

## 🎨 UI Features

- ✅ Responsive design (mobile, tablet, desktop)
- ✅ Dark/Light mode toggle
- ✅ Toast notifications
- ✅ Loading states
- ✅ Error handling
- ✅ Empty states
- ✅ Data tables with pagination
- ✅ Form validation
- ✅ Modal dialogs

## 📝 Documentation

- [SETUP_GUIDE.md](./SETUP_GUIDE.md) - Comprehensive setup guide
- [IMPLEMENTATION_SUMMARY.md](./IMPLEMENTATION_SUMMARY.md) - Implementation details
- [backend/README.md](./backend/README.md) - Backend documentation
- [backend/docs/API.md](./backend/docs/API.md) - Complete API reference

## 🚀 Deployment

### Production Checklist
- [ ] Set `NODE_ENV=production`
- [ ] Change `JWT_SECRET` to strong random value
- [ ] Update `CORS_ORIGIN` to your domain
- [ ] Use strong database password
- [ ] Configure HTTPS/SSL
- [ ] Setup database backups
- [ ] Configure monitoring
- [ ] Setup CI/CD pipeline

### Recommended Platforms
- **Database**: Railway, Neon, AWS RDS
- **Backend**: Railway, Render, AWS EC2, DigitalOcean
- **Frontend**: Vercel, Netlify, AWS S3

## 🤝 Contributing

Feel free to submit issues and enhancement requests!

## 📄 License

This project is open source and available under the MIT License.

## 🎉 What's Included

✅ Full-stack medical management system  
✅ 25+ API endpoints  
✅ Professional admin dashboard  
✅ Production-ready architecture  
✅ Comprehensive documentation  
✅ Docker configuration  
✅ Test data with 6 user accounts  
✅ Security best practices  
✅ Type-safe code (TypeScript)  
✅ Error handling & logging  
✅ Responsive design  
✅ Dark mode support  

## 🚀 Getting Started

1. Clone the repository
2. Follow [SETUP_GUIDE.md](./SETUP_GUIDE.md)
3. Login to admin dashboard
4. Start managing appointments, services, and users

---

**Ready for production use. Built with ❤️ for healthcare excellence.**
