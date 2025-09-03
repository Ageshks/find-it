# Ride Sharing Module – Student App

This module adds a **bike ride-sharing feature** to your student app. Students can post a ride vacancy, and others can join by accepting the ride. It is lightweight, simple to integrate, and backend-ready.

---

## Features

- **Post a Ride** – any student can post a ride with origin, destination, time, and available seats  
- **Browse Rides** – view rides with open seats in real-time  
- **Join a Ride** – one-tap accept, with automatic seat count updates  
- **View Participants** – ride owner can see who joined  
- **GetX State Management** – reactive UI with clear MVC structure  
- **Backend Ready** – works with any REST API (Node.js suggested)  

---

## Architecture

- **Frontend:** Flutter + GetX (MVC)  
- **Backend (suggested):** Node.js + Express + MongoDB (or your existing CRM backend)  

**Data flow:**  
- `RideController` manages API calls and state  
- Pages: `PostRidePage`, `RideListPage`, `RideDetailPage`  
- Model: `RidePost`  

---

## Data Model

```dart
class RidePost {
  final String id;
  final String ownerId;
  final String from;
  final String to;
  final DateTime time;
  final int seatsAvailable;
  final String notes;
  final List<String> participants;

  // ...fromJson() and toJson() included
}
