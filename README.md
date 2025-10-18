# AI Bank - Financial AI Assistant

A beautiful Flutter app for your hackathon project featuring an AI-powered financial assistant with a modern, minimalist design.

## Features

### 🏠 Home Page
- **Profile Card**: Beautiful user profile display with avatar, name, email, and last active status
- **Stats Cards**: Data points and AI chat statistics with animated counters
- **Recent Topics**: Quick access to frequently discussed financial topics
- **Quick Actions**: Easy navigation to history and insights
- **Floating Action Button**: Direct access to AI chat

### 🤖 AI Chat
- **Real-time Chat Interface**: Modern chat UI with message bubbles
- **Typing Indicators**: Visual feedback during AI responses
- **Smart Responses**: Context-aware dummy responses based on keywords
- **Chat History**: Accessible via app bar action
- **Clear Chat**: Option to reset conversation

### 🎨 Design System
- **Color Scheme**: White background with black text and lime green primary color
- **Typography**: Montserrat font family with consistent text styles
- **Cards**: Beautiful elevated cards with subtle shadows and rounded corners
- **Animations**: Smooth transitions and micro-interactions
- **Responsive**: Optimized for mobile devices

## Project Structure

```
lib/
├── src/
│   ├── common/
│   │   ├── models/           # Data models (UserProfile, ChatMessage, ChatSession)
│   │   └── constants/        # App routes and constants
│   ├── config/
│   │   ├── styles/           # Theme, colors, and text styles
│   │   └── router/           # Navigation configuration
│   └── features/
│       ├── home/             # Home page with profile and stats
│       ├── ai_chat/          # AI chat interface
│       └── initialization/   # Splash screen
```

## Getting Started

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the App**
   ```bash
   flutter run
   ```

## TODO Items for Implementation

- [ ] Connect to real AI API endpoints
- [ ] Implement actual data persistence
- [ ] Add user authentication
- [ ] Create expanded history page
- [ ] Add insights and analytics
- [ ] Implement real-time data updates
- [ ] Add push notifications
- [ ] Create settings page

## Design Philosophy

This app follows a clean, minimalist design approach with:
- **White background** for clean, professional look
- **Black text** for excellent readability
- **Lime green primary color** for energy and growth
- **Card-based layout** for organized information
- **Consistent spacing** and typography
- **Subtle animations** for enhanced UX

Perfect for a hackathon project with room for rapid iteration and feature additions!
