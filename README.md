MediChain — Multi-Role Healthcare Management Platform
A comprehensive healthcare management platform built with Laravel 12 and MySQL, supporting three distinct user roles (Patients, Doctors, Admins) with role-based access control, telemedicine, emergency ambulance dispatch, and secure medical record sharing.

Features
👨‍⚕️ For Patients
Book appointments with dynamic slot selection

Join telemedicine video consultations (Twilio Video API)

Request emergency ambulance dispatch with real-time hospital bed availability

Share medical records securely with providers (hospitals, insurance companies)

Log health metrics (weight, blood pressure, heart rate) and receive automated recommendations

Receive email notifications for booking confirmations

👨‍🔬 For Doctors
Manage appointment schedules

Conduct video consultations and save prescriptions

Access patient-shared medical records (with expiry & consent validation)

View emergency requests from assigned patients

🏥 For Admins
Manage user accounts and role assignments

Monitor hospital bed and resource availability

Oversee complaint and SLA compliance

Generate system-wide reports

🔧 Technical Highlights
Row-level locking (FOR UPDATE) to prevent appointment double-booking under concurrent requests

Route-level middleware enforcing role-based access control (RBAC)

Database transactions for ambulance dispatch and resource allocation

Signed-access routing for secure medical record sharing with expiry dates

Automated email notifications via Laravel Mail

Twilio Video API integration for real-time telemedicine

Tech Stack
Category	Technologies
Backend	Laravel 12, PHP 8.2
Database	MySQL
Video API	Twilio Video API
Authentication	Laravel Breeze / Sanctum
Frontend	Blade Templating, Bootstrap, JavaScript
Email	Laravel Mail (SMTP)
Installation
Prerequisites
PHP >= 8.2

Composer

MySQL >= 5.7

Database Schema
The database includes the following main tables:

users — authentication and role management

appointments — booking engine with row-locking support

medical_records — patient health records

medical_record_shares — secure record sharing with expiry dates

telemedicine_sessions — Twilio video call logs and prescriptions

ambulance_requests — emergency dispatch with resource checks

health_metrics — patient vitals and rule-based recommendations
Node.js & NPM (optional, for frontend assets)

Twilio account (for video calling)
