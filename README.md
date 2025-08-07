# Barcode Scanner App

A Flutter application for scanning barcodes and QR codes with local storage and CSV export functionality.

## Features

- **Barcode & QR Code Scanning**: Scan various types of barcodes and QR codes using the device camera
- **Local Storage**: All scanned data is stored locally using Hive database
- **History Management**: View all scanned barcodes with timestamps and details
- **CSV Export**: Export scanned data to CSV format for external use
- **Modern UI**: Clean and intuitive user interface with Material Design 3
- **State Management**: Built with Riverpod for efficient state management

## Tech Stack

- **Flutter**: Cross-platform mobile development framework
- **Riverpod**: State management solution
- **Hive**: Local NoSQL database for data persistence
- **Mobile Scanner**: Camera-based barcode scanning
- **CSV**: Data export functionality
- **Share Plus**: File sharing capabilities

## Project Structure

```
lib/
├── core/
│   ├── constants/     # App constants and storage keys
│   ├── theme/         # App theming and colors
│   └── utils/         # Utility functions (CSV, data formatting)
├── data/
│   ├── models/        # Data models (BarcodeModel)
│   ├── repository/    # Data access layer
│   └── services/      # Storage service (Hive)
├── presentation/
│   ├── pages/         # UI pages (Home, Scanner, History)
│   ├── providers/     # Riverpod providers
│   └── widgets/       # Reusable UI components
└── main.dart          # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK (3.8.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd barcode
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate Hive adapters:
```bash
flutter packages pub run build_runner build
```

4. Run the app:
```bash
flutter run
```

## Usage

### Scanning Barcodes

1. Open the app and tap "Start Scanning"
2. Grant camera permission when prompted
3. Position the barcode/QR code within the camera frame
4. The app will automatically detect and display the scanned code
5. Tap "Save" to store the barcode in local storage

### Viewing History

1. From the home screen, tap "View History"
2. Browse all previously scanned barcodes
3. Tap on any item to view detailed information
4. Use the delete button to remove individual items
5. Use the menu to clear all data or export to CSV

### Exporting Data

1. From the history page, tap the menu icon (⋮)
2. Select "Export to CSV"
3. The app will generate a CSV file with all scanned data
4. Use the share functionality to save or send the file

## Data Model

Each scanned barcode includes:
- **Code**: The actual barcode/QR code value
- **Type**: The format type (QR, Code128, etc.)
- **Scanned At**: Timestamp when the code was scanned
- **Description**: Optional user-provided description

## Permissions

The app requires the following permissions:
- **Camera**: For scanning barcodes and QR codes
- **Storage**: For saving CSV export files

## Dependencies

- `flutter_riverpod`: State management
- `mobile_scanner`: Barcode scanning
- `hive`: Local database
- `csv`: CSV file generation
- `path_provider`: File system access
- `share_plus`: File sharing
- `permission_handler`: Camera permissions
- `intl`: Date/time formatting

## Development

### Code Generation

After modifying the `BarcodeModel` class, regenerate Hive adapters:
```bash
flutter packages pub run build_runner build
```

### Testing

Run tests with:
```bash
flutter test
```

## License

This project is licensed under the MIT License.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## Support

For issues and questions, please create an issue in the repository.
