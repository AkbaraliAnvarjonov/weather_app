# Ob-havo Ilovasi — Weather App

## Arxitektura

```
lib/
├── core/
│   ├── di/               # Dependency injection (get_it)
│   ├── either/           # Functional Either<L,R> type
│   ├── error/            # Failures & Exceptions
│   ├── usecase/          # Abstract UseCase
│   └── utils/            # Constants (API key, regions)
│
└── features/
    └── weather/
        ├── data/
        │   ├── datasources/    # WeatherRemoteDataSource (Dio)
        │   ├── models/         # WeatherModel (JSON parsing)
        │   └── repository/     # WeatherRepositoryImpl (part of)
        ├── domain/
        │   ├── entities/       # WeatherEntity, RegionEntity
        │   ├── repository/     # Abstract WeatherRepository
        │   └── usecases/       # GetWeatherByCoords, GetWeatherByCity
        └── presentation/
            ├── bloc/           # WeatherBloc, Events, States
            ├── pages/          # WeatherPage
            └── widgets/        # RegionSelectorSheet, WeatherInfoCard
```

## Xususiyatlar

- ✅ **Joriy joylashuv** — Ilova ishga tushganda avtomatik aniqlanadi
- ✅ **Fallback** — Geolokatsiya ishlamasa Toshkent ko'rsatiladi
- ✅ **14 viloyat** — O'zbekistonning barcha viloyatlari + Qoraqalpog'iston
- ✅ **Pull-to-refresh** — Yuqoriga tortib yangilash
- ✅ **Animatsiyali fon** — Ob-havo holatiga qarab rang o'zgaradi
- ✅ **Xato holatlari** — Internet yo'q, server xatosi holatlari alohida ko'rsatiladi

## Ko'rsatiladigan ma'lumotlar

| Ma'lumot        | Tavsif                                       |
|-----------------|----------------------------------------------|
| Hudud nomi      | Tanlangan viloyat yoki API dan kelgan shahar |
| Harorat         | Selsiy (°C)                                  |
| Ob-havo tavsifi | O'zbek tilida (lang=uz)                      |
| Namlik          | % (Humidity)                                 |
| Shamol tezligi  | m/s (Wind speed)                             |
| His qilinadi    | Feels like °C                                |
| Min/Max         | Kunlik harorat diapazoni                     |

## Ishlatilgan Texnologiyalar

- `flutter_bloc` — State management
- `get_it` — Dependency injection
- `dio` — HTTP requests
- `geolocator` — GPS lokatsiya
- `equatable` — Value equality
