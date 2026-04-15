## Лабораторная работа №3. Flutter: структура UI и компонентный подход

**ФИО:** Ханов Владислав и Журавский Евгений
**Группа:** ИСП-231
**Дата сдачи:** 15.04.2026

### Что мы изучили?

1. Мы научились создавать классы-виджеты
2. Научились переносить виджеты в отдельные файлы
3. Научились передавать данные через параметры

### Финальное приложение

![Финальное приложение](./img/step6_Zhuravskii_Khanov.png)

### Ссылка на репозиторий

[GitHub репозиторий](https://github.com/vvkkdehg/Flutter_Lab3_Khanov_Zhuravskiy)

### Как запустить?

1. Клонировать проект с GitHub
2. Открыть его в VS Code
3. Ввести в терминал `flutter run -d chrome`

### Ответы на вопросы

#### 1. Зачем выносить виджеты в отдельные файлы?

**Плюсы:**
- Код становится читаемым и поддерживаемым
- Виджеты можно переиспользовать
- Удобно работать в команде
- Проще тестировать

**Если всё в main.dart:**
- Файл разрастается
- Сложно ориентироваться в коде
- Нельзя переиспользовать виджеты
- Частые конфликты при merge

---

#### 2. Что такое BuildContext?

**BuildContext** — это ссылка на местоположение виджета в иерархии (дереве) виджетов. Он сообщает фреймворку, где именно находится виджет, и позволяет обращаться к родительским виджетам, темам (Theme), локализации и находить другие элементы.


---

#### 3. Отличия StatelessWidget и StatefulWidget

| StatelessWidget | StatefulWidget |
|----------------|----------------|
| Нет внутреннего состояния | Есть состояние (State) |
| Не меняется после создания | Может меняться через `setState()` |
| Один класс | Два класса (Widget + State) |

**Пример StatelessWidget:**  
```dart
class MyText extends StatelessWidget {
  final String text;
  const MyText(this.text);
  
  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}
```

**Пример StatefulWidget:**
```dart
class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  int currentDice = 1;

  void rollDice() {
    setState(() {
      currentDice = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/images/dice-$currentDice.png'),
        ElevatedButton(onPressed: rollDice, child: Text('Roll Dice')),
      ],
    );
  }
}
```

---

#### 4. Почему Random() создаётся на уровне файла, а не внутри rollDice()?
Random() создаётся на уровне файла, а не внутри rollDice(), потому что:

    Производительность — объект создаётся один раз, а не при каждом нажатии кнопки

    Качество случайности — один генератор даёт более равномерное распределение чисел

    Экономия памяти — меньше мусора для сборщика