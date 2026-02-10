# 🔧 ПОМОЩНИК: КРОК ЗА КРОКОМ КОМПІЛЯЦІЯ

## ✅ КРОК 1: ПЕРЕВІРКА (5 хвилин)

Запустіть **PowerShell** від адміністратора:

```powershell
# Перевірте чи встановлений NSIS
Test-Path "C:\Program Files\NSIS\makensis.exe"
```

**Результат:**
- ✅ `True` → NSIS встановлений, йди до КРОКУ 2
- ❌ `False` → NSIS не встановлений, йди до КРОКУ 0

---

## ⚙️ КРОК 0: ВСТАНОВЛЕННЯ NSIS (якщо потрібен)

### **Варіант А: Завантажити та встановити**

1. Перейдіть на: https://sourceforge.net/projects/nsis/files/
2. Натисніть найновішу версію (напр. **nsis-3.x-setup.exe**)
3. Запустіть встановлювач
4. Натисніть **Next** → **I Agree** → **Install**
5. **Finish** і перезавантажте ПК
6. Запустіть PowerShell команду ще раз:
   ```powershell
   Test-Path "C:\Program Files\NSIS\makensis.exe"
   ```

### **Варіант Б: У вас є зразу NSIS встановлений?**

Запустіть команду в PowerShell:
```powershell
& "C:\Program Files\NSIS\makensis.exe" --version
```

Якщо видите версію (3.08 або більше) - все ОК! ✅

---

## 🔨 КРОК 2: КОМПІЛЯЦІЯ (30 секунд)

Запустіть **PowerShell від адміністратора** та введіть:

```powershell
cd "C:\Users\R7\Documents\Clean"
& "C:\Program Files\NSIS\makensis.exe" "Windows-Cleanup-Installer.nsi"
```

**Чекайте 30-60 секунд...**

Повинні видеть щось подібне:
```
MakeNSIS v3.08
Processing configuration: Windows-Cleanup-Installer.nsi
...
Output: "Windows-Cleanup-Setup.exe"
Install: "0 - 0 bytes" (complete)
Uninstall: "0 - 0 bytes" (complete)
...
Successfully created installer: ...Windows-Cleanup-Setup.exe
```

---

## ✅ КРОК 3: ПЕРЕВІРКА РЕЗУЛЬТАТУ

Перевірте чи файл створений:

```powershell
# Перейдіть в папку
cd "C:\Users\R7\Documents\Clean"

# Перевірте чи є файл
ls | grep "Setup.exe"

# Або всі .exe файли
ls *.exe
```

**Результат:**
- ✅ Видите `Windows-Cleanup-Setup.exe` → Успіх! 🎉
- ❌ Файл не видите → Переходьте до розв'язання помилок нижче

---

## ❌ РОЗВ'ЯЗАННЯ ПОМИЛОК

### **Помилка: "makensis.exe не знайдено"**

```
& "C:\Program Files\NSIS\makensis.exe" : The term '...' is not recognized
```

**Розв'язок:**
```powershell
# Спробуйте альтернативний шлях
& "C:\Program Files (x86)\NSIS\makensis.exe" "Windows-Cleanup-Installer.nsi"
```

Якщо не спрацює → **NSIS не встановлений**, джіть до КРОКУ 0.

---

### **Помилка: "файл не знайдено" або "File error"**

```
!include: could not find "MUI2.nsh"
```

**Розв'язок:**

1. Перевірте що ви в правильній папці:
   ```powershell
   cd "C:\Users\R7\Documents\Clean"
   pwd  # Повинно показати правильну папку
   ```

2. Перевірте що всі 8 файлів на місці:
   ```powershell
   ls | grep -E "(Cleanup|Reference|README|Setup|nsi|bat|vbs|md)"
   ```

3. Якщо щось не вистачає → Переустановіть з нашої папки

---

### **Помилка: "Permission denied"**

```
Access is denied
```

**Розв'язок:**
- Запустіть PowerShell від адміністратора (Ctrl+Shift+Enter)
- Spób запустити команду ще раз

---

## 🚀 АЛЬТЕРНАТИВНИЙ СПОСОБ (якщо PowerShell не спрацював)

Запустіть безпосередньо батник:

```powershell
# 1. Перейдіть в папку
cd "C:\Users\R7\Documents\Clean"

# 2. Запустіть батник від адміністратора
Start-Process "Build-Setup.bat" -Verb runAs

# 3. Дождаться завершення (покасувати Enter у вікні)
```

---

## 📊 ПОЛНА КОМАНДНА ПОСЛІДОВНІСТЬ

Копіюйте та вставляйте по одній команді в PowerShell:

```powershell
# 1. Перейдіть в папку
cd "C:\Users\R7\Documents\Clean"

# 2. Перевірте наявність файлів
ls *.nsi

# 3. Перевірте NSIS
& "C:\Program Files\NSIS\makensis.exe" --version

# 4. Запустіть компіляцію
& "C:\Program Files\NSIS\makensis.exe" "Windows-Cleanup-Installer.nsi"

# 5. Перевірте результат
ls *.exe

# 6. Якщо все ОК, запустіть інстлер
.\Windows-Cleanup-Setup.exe
```

---

## 💡 ЯКЩО УСІХ НЕ СПРАЦЮВАЛО

**Спробуйте це простіше:**

1. Напишіть в чаті: **Яка саме помилка?** (копіюйте весь текст помилки)
2. Або скішуть скрін екрана з помилкою
3. Я допоможу вам розв'язати конкретну проблему

---

## 🎯 ЧЕКЛІСТ

- [ ] NSIS встановлений (перевірено командою)
- [ ] Всі 8 файлів в папці `C:\Users\R7\Documents\Clean\`
- [ ] PowerShell запущений від адміністратора
- [ ] Введена команда компіляції
- [ ] Очікував 30-60 секунд
- [ ] Файл `Windows-Cleanup-Setup.exe` створений ✅

**Якщо який-то пункт має ❌ → це був причина!**

---

**Напишіть мені: На якому кроку застрялли? Яка помилка?** 🔍
