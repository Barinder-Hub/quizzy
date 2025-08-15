# 🧠 Queezy - Interactive Quiz Game App

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Socket.io](https://img.shields.io/badge/Socket.io-black?style=for-the-badge&logo=socket.io&badgeColor=010101)](https://socket.io)

A modern, real-time multiplayer quiz application built with Flutter that brings the excitement of trivia games to your fingertips. Challenge friends, join public rooms, or test your knowledge solo across multiple categories.

## ✨ Features

### 🎮 Game Modes
- **Single Player**: Practice and improve your knowledge
- **Multiplayer Rooms**: Create or join quiz rooms with friends
- **Real-time Competition**: Live gameplay with socket-based synchronization

### 🏆 Core Features
- **Multiple Categories**: Science, Technology, Sports, Arts, History, and more
- **Difficulty Levels**: Easy, Medium, Hard questions
- **Live Leaderboards**: Track your progress and compete globally
- **Room System**: Create private rooms with custom room codes
- **Avatar Customization**: Choose from multiple avatar options
- **Score Tracking**: Detailed game statistics and performance analytics

### 🎨 User Experience
- **Beautiful UI/UX**: Modern design with smooth animations
- **Dark/Light Theme**: Adaptive theme support
- **Onboarding Flow**: Intuitive first-time user experience
- **Profile Management**: Customize your gaming profile
- **Social Features**: Invite friends and share achievements

## 📱 Screenshots

### Main Screens
<!-- Add your main app screenshots here -->
| Home Screen | Quiz Categories | Difficulty Selection |
|------------|-----------------|---------------------|
| ![Home](screenshots/home.png) | ![Categories](screenshots/categories.png) | ![Difficulty](screenshots/difficulty.png) |

### Gameplay
<!-- Add gameplay screenshots here -->
| Quiz Question | Results | Leaderboard |
|---------------|---------|-------------|
| ![Quiz](screenshots/quiz.png) | ![Results](screenshots/results.png) | ![Leaderboard](screenshots/leaderboard.png) |

### Room Features
<!-- Add room/multiplayer screenshots here -->
| Create Room | Join Room | Invite Friends |
|-------------|-----------|----------------|
| ![Create](screenshots/create_room.png) | ![Join](screenshots/join_room.png) | ![Invite](screenshots/invite.png) |

### Profile & Settings
<!-- Add profile screenshots here -->
| Profile | Edit Profile | Avatar Selection |
|---------|--------------|------------------|
| ![Profile](screenshots/profile.png) | ![Edit](screenshots/edit_profile.png) | ![Avatar](screenshots/avatar.png) |

## 🏗️ Architecture

### Tech Stack
- **Framework**: Flutter 3.7.2+
- **State Management**: Flutter Bloc/Cubit
- **Networking**: Dio with Retrofit
- **Real-time Communication**: Socket.io Client
- **Local Storage**: Shared Preferences & Flutter Secure Storage
- **Routing**: GoRouter for navigation
- **Design**: Material Design 3

### Project Structure
```
lib/
├── common/           # Common utilities and observers
├── di/               # Dependency injection setup
├── model/            # Core data models
├── routes/           # Navigation and routing
├── screens/          # UI screens and business logic
│   ├── cubit/        # State management (Cubits)
│   ├── models/       # Screen-specific models
│   ├── screens/      # UI screens
│   ├── service/      # API services
│   └── widget/       # Reusable widgets
├── service/          # Core services (network, storage, etc.)
├── theme/            # App theming and styling
└── widgets/          # Global reusable widgets
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/queezy.git
   cd queezy
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate required files**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

#### Android
```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

#### iOS
```bash
flutter build ios --release
```

#### macOS (if enabled)
```bash
flutter build macos --release
```

## 🔧 Configuration

### Environment Setup
Create necessary configuration files for different environments:

1. **API Configuration**: Update the base URL in `lib/common/common.dart`
2. **Socket Configuration**: Configure socket endpoints in `lib/service/socket_service.dart`

### Dependencies
Key dependencies used in this project:
- `flutter_bloc: ^9.1.0` - State management
- `dio: ^5.7.0` - HTTP client
- `socket_io_client: ^3.1.2` - Real-time communication
- `go_router: ^15.1.1` - Navigation
- `shared_preferences: ^2.3.2` - Local storage
- `flutter_secure_storage: ^9.2.2` - Secure storage
- `fl_chart` - Charts and analytics
- `loading_animation_widget: ^1.3.0` - Loading animations

## 🎯 Usage

### Creating a Quiz Room
1. Open the app and navigate to "Create Room"
2. Select your preferred category and difficulty
3. Choose question type (Multiple Choice, True/False)
4. Share the room code with friends
5. Start the quiz when all players join

### Joining a Room
1. Tap "Join Room" from the home screen
2. Enter the room code shared by your friend
3. Wait for the host to start the game
4. Compete in real-time!

### Single Player Mode
1. Select "Play Solo" from the home screen
2. Choose category and difficulty
3. Answer questions to improve your ranking
4. Track your progress in the leaderboard

## 🏆 Game Features

### Question Types
- **Multiple Choice**: Select from 4 options
- **True/False**: Binary choice questions
- **Category-specific**: Tailored questions for each topic

### Scoring System
- Correct answers: Points based on difficulty
- Speed bonus: Extra points for quick responses
- Streak multiplier: Bonus for consecutive correct answers

### Achievements
- First Win
- Quiz Master (Multiple categories)
- Speed Demon (Fast responses)
- Social Player (Room creator)

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines
- Follow Flutter/Dart best practices
- Write tests for new features
- Update documentation as needed
- Use conventional commit messages

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Open Trivia Database for question content
- Flutter community for amazing packages
- Socket.io for real-time functionality
- Material Design for UI inspiration

## 📞 Support

Having issues? Need help?
- Create an [Issue](https://github.com/yourusername/queezy/issues)
- Check our [Wiki](https://github.com/yourusername/queezy/wiki)
- Join our community discussions

## 🚀 Roadmap

- [ ] Tournament mode
- [ ] Custom question creation
- [ ] Voice questions
- [ ] Advanced analytics
- [ ] Social media sharing
- [ ] Offline mode support
- [ ] Multiple language support

---

**Made with ❤️ using Flutter**

⭐ Star this repo if you found it helpful!