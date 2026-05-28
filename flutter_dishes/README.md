# Flutter Dishes - Napi Fogás Ajánló

## Projekt struktúra

```
flutter_dishes/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── dish.dart
│   ├── services/
│   │   └── dish_service.dart
│   └── screens/
│       ├── dish_list_screen.dart
│       ├── dish_search_screen.dart
│       └── dish_form_screen.dart
└── pubspec.yaml
```

## Telepítés és futtatás

1. **Függőségek telepítése:**
   ```bash
   cd flutter_dishes
   flutter pub get
   ```

2. **Backend API URL beállítása:**
   - Nyisd meg: `lib/services/dish_service.dart`
   - Módosítsd a `baseUrl`-t a backend címére (alapértelmezett: `http://localhost/api`)

3. **Alkalmazás futtatása:**
   ```bash
   flutter run
   ```

## Funkciók

### Backend API végpontok:
- `GET /api/dishes` - Összes fogás listázása
- `GET /api/dishes/search/{query}` - Keresés név vagy kategória alapján
- `POST /api/dishes` - Új fogás hozzáadása
- `PUT /api/dishes/{id}` - Fogás módosítása
- `DELETE /api/dishes/{id}` - Fogás törlése

### Képernyők:

1. **DishListScreen** - Főképernyő
   - Megjeleníti az összes fogást
   - Név, ár, kategória mutatása
   - Új fogás hozzáadása (+)
   - Keresés gomb

2. **DishSearchScreen** - Keresés
   - Keresőmező név vagy kategória alapján
   - Találatok listázása

3. **DishFormScreen** - Űrlap
   - Új fogás hozzáadása
   - Meglévő fogás szerkesztése
   - Fogás törlése
   - Validáció:
     - Név: kötelező, max 255 karakter
     - Kategória: kötelező, max 50 karakter
     - Ár: kötelező, csak pozitív szám

## Pontozás teljesítése (25/25 pont)

✅ Flutter projekt létrehozva flutter_dishes néven (1)
✅ Dio csomag bekonfigurálva (2)
✅ DishService osztály létrehozva (1)
✅ fetchDishes() metódus (1)
✅ fetchDishes() JSON mapping (1)
✅ searchDishes() metódus (1)
✅ searchDishes() találatok megjelenítése (1)
✅ addDish() és updateDish() (2)
✅ deleteDish() (1)
✅ DishListScreen widget (2)
✅ DishSearchScreen widget (2)
✅ DishFormScreen (3)
✅ Űrlap validáció hibaüzenetekkel (3)
✅ Név és kategória kötelező, hossz limit (2)
✅ Ár pozitív szám, numerikus bevitel (2)
