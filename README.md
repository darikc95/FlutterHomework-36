# Flutter Study Hub

Учебный проект для демонстрации:

- `BLoC / Cubit`
- `Dependency Injection`
- `Dio`
- `Drift`
- `Animations`
- `Clean Architecture + MVVM`

## Идея проекта

Приложение загружает список учебных карточек с удалённого API через `Dio`,
показывает их на экране и позволяет сохранять элементы в избранное через
локальную базу `Drift`.

`Cubit` в проекте используется как `ViewModel`, а зависимости собираются через
`GetIt`.

## Что именно показывает проект

1. `Dio`
   Загрузка списка уроков из `jsonplaceholder.typicode.com`.
2. `Drift`
   Сохранение избранных уроков в локальную SQLite-базу.
3. `Dependency Injection`
   Регистрация `Dio`, `AppDatabase`, data source, repository, use case и cubit в
   `GetIt`.
4. `BLoC / MVVM`
   Экран подписан на `LessonsCubit`, а бизнес-логика вынесена из UI.
5. `Animations`
   Используются `AnimatedContainer`, `AnimatedRotation`,
   `TweenAnimationBuilder`, анимация появления карточек и анимация кнопки
   избранного.

## Структура

```text
lib/
  app/
  core/
    constants/
    di/
    theme/
  features/
    lessons/
      data/
      domain/
      presentation/
```

## Основные файлы

- `lib/core/di/service_locator.dart` - настройка DI
- `lib/features/lessons/data/datasources/lessons_remote_data_source.dart` - Dio
- `lib/features/lessons/data/datasources/app_database.dart` - Drift
- `lib/features/lessons/data/repositories/lessons_repository_impl.dart` - связь data/domain
- `lib/features/lessons/presentation/view_models/lessons_cubit.dart` - BLoC ViewModel
- `lib/features/lessons/presentation/pages/lessons_page.dart` - UI + animations

## Запуск

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Проверка

```bash
flutter analyze
flutter test
```
