# ZAOD Earning Platform

A Flutter-based earning application where users can watch rewarded ads to earn money, with a referral system and advertiser campaigns.

## Features

### User Features
- **Watch Ads & Earn**: Watch rewarded video ads and earn $0.002 per ad
- **Daily Task Limits**: Different plans available (Free: 50, Starter: 100, Pro: 200, Premium: 400, VIP: Unlimited)
- **Referral System**: Earn 5% commission from your referrals' earnings
- **Withdrawal System**: Multiple payment methods (JazzCash, EasyPaisa, Binance, Skrill, Bank, Payoneer)
- **Transaction History**: Track all earnings and withdrawals

### Advertiser Features
- **Create Campaigns**: Advertise products/services through rewarded ads
- **Budget Management**: Set and manage ad campaign budgets
- **Analytics**: View campaign performance and statistics

### Admin Features
- **User Management**: View, block/unblock users
- **Withdrawal Approval**: Approve or reject withdrawal requests
- **Platform Statistics**: Monitor total users, earnings, and withdrawals
- **Role Management**: Assign admin, advertiser, or user roles

## Technical Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase
  - Firebase Authentication
  - Cloud Firestore
  - Firebase Storage
- **Ads**: Google Mobile Ads (AdMob Rewarded Ads)
- **State Management**: Provider
- **UI**: Material Design 3 with Dark Theme

## Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Android Studio / VS Code
- Firebase Account
- AdMob Account

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd zaod_earning
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Add an Android app to your Firebase project
   - Download `google-services.json` and place it in `android/app/`
   - Update `firebase_options.dart` with your Firebase configuration
   - Deploy Firestore rules: `firebase deploy --only firestore:rules`

4. **Configure AdMob**
   - Create an AdMob account at [AdMob](https://admob.google.com/)
   - Create a rewarded ad unit
   - Update the ad unit ID in `lib/providers/ads_provider.dart`
   - Add your AdMob App ID in `android/app/src/main/AndroidManifest.xml`

5. **Run the app**
   ```bash
   flutter run
   ```

## Firebase Setup

### Firestore Collections

#### users/`
```json
{
  "uid": "string",
  "email": "string",
  "displayName": "string",
  "role": "user|advertiser|admin",
  "balance": "number",
  "createdAt": "timestamp",
  "completedTasks": "number",
  "dailyTasksDone": "number",
  "lastTaskDate": "timestamp",
  "referralCode": "string",
  "referredBy": "string",
  "plan": "free|starter|pro|premium|vip",
  "isBlocked": "boolean",
  "referralEarnings": "number"
}
```

#### transactions/
```json
{
  "userId": "string",
  "amount": "number",
  "type": "adReward|referralBonus|withdrawal|deposit|planPurchase",
  "status": "completed|pending|failed|cancelled",
  "createdAt": "timestamp",
  "description": "string"
}
```

#### withdrawals/
```json
{
  "userId": "string",
  "amount": "number",
  "method": "jazzCash|easyPaisa|binance|skrill|bank|payoneer",
  "accountDetails": "string",
  "status": "pending|approved|rejected|processing",
  "createdAt": "timestamp",
  "processedAt": "timestamp",
  "rejectionReason": "string"
}
```

#### campaigns/
```json
{
  "advertiserId": "string",
  "name": "string",
  "budget": "number",
  "spent": "number",
  "views": "number",
  "status": "active|paused|completed",
  "createdAt": "timestamp"
}
```

#### referrals/
```json
{
  "referrerId": "string",
  "referredId": "string",
  "createdAt": "timestamp",
  "status": "active|inactive"
}
```

### Deploy Firestore Rules
```bash
firebase deploy --only firestore:rules
```

### Deploy Firestore Indexes
```bash
firebase deploy --only firestore:indexes
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── firebase_options.dart        # Firebase configuration
├── models/
│   ├── user_model.dart          # User data model
│   ├── transaction_model.dart   # Transaction data model
│   └── withdrawal_model.dart    # Withdrawal data model
├── providers/
│   ├── auth_provider.dart       # Authentication state
│   ├── user_provider.dart       # User data management
│   ├── ads_provider.dart        # Ad loading and rewards
│   └── theme_provider.dart      # Theme management
├── screens/
│   ├── splash_screen.dart       # App splash screen
│   ├── login_screen.dart        # Login screen
│   ├── signup_screen.dart       # Registration screen
│   ├── dashboard_screen.dart    # Main dashboard
│   ├── wallet_screen.dart       # Wallet and transactions
│   ├── withdrawal_screen.dart   # Withdrawal request
│   ├── profile_screen.dart      # User profile
│   ├── settings_screen.dart     # App settings
│   ├── main_navigation.dart     # Bottom navigation
│   ├── admin_panel_screen.dart  # Admin panel
│   └── advertiser_dashboard_screen.dart  # Advertiser panel
├── theme/
│   └── app_theme.dart           # App theme configuration
└── widgets/
    ├── neon_button.dart         # Custom neon button
    ├── balance_card.dart        # Balance display card
    ├── task_card.dart           # Task/ad card
    └── referral_card.dart       # Referral code card
```

## Withdrawal Requirements

Users must meet the following criteria to request a withdrawal:
1. **Minimum Balance**: $30 USD
2. **Account Age**: 7+ days old
3. **Completed Tasks**: 40+ tasks

## Earning Plans

| Plan    | Daily Tasks | Price       |
|---------|-------------|-------------|
| Free    | 50          | Free        |
| Starter | 100         | $5/month    |
| Pro     | 200         | $10/month   |
| Premium | 400         | $20/month   |
| VIP     | Unlimited   | $50/month   |

## Security

- Role-based access control (RBAC)
- Firestore security rules
- Input validation
- Rate limiting (via Firebase)
- Account blocking for fraud prevention

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is proprietary and confidential. Unauthorized copying, distribution, or use is strictly prohibited.

## Support

For support, contact us via:
- WhatsApp: [Your Support Number]
- Email: [Your Support Email]

---

Built with Flutter and Firebase by ZAOD Team
