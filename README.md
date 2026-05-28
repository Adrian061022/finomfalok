# FinomFalók - Napi Fogás Ajánló

Egy egyszerű webapplikáció éttermek napi menü kezeléséhez, Laravel backend és Flutter frontend használatával.

## Projekt struktúra

- **backend/** - Laravel 11 REST API
- **flutter_dishes/** - Flutter web alkalmazás

## Backend (Laravel)

### Telepítés

```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan db:seed
```

### Futtatás

**XAMPP használatával:**
- Helyezd a projektet: `C:\xampp\htdocs\finomfalok`
- Indítsd el az Apache-t
- API elérhető: `http://localhost/finomfalok/backend/public/api`

**Vagy beépített szerver:**
```bash
php artisan serve
```

### API végpontok

- `GET /api/dishes` - Összes fogás
- `GET /api/dishes/search/{query}` - Keresés
- `POST /api/dishes` - Új fogás
- `PUT /api/dishes/{id}` - Módosítás
- `DELETE /api/dishes/{id}` - Törlés

## Frontend (Flutter)

### Telepítés

```bash
cd flutter_dishes
flutter pub get
```

### API URL beállítása

Szerkeszd: `flutter_dishes/lib/services/dish_service.dart`
```dart
final String baseUrl = 'http://localhost/finomfalok/backend/public/api';
```

### Futtatás

```bash
flutter run -d chrome
```

## Követelmények

- PHP 8.2+
- Composer
- Flutter 3.0+
- XAMPP (Apache + MySQL)

## Licensz

Ez egy oktatási projekt.
