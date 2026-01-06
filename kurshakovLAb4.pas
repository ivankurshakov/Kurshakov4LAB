program lab4;
uses
  Crt, System;
type
  PNode = ^TNode;
  TNode = record
    data: Integer;
    prev, next: PNode;
  end;
var
  head, tail: PNode;
  currentMenu: Integer = 1;
  quit: Boolean = False;
{ Проверка: пуст ли список }
function IsEmpty: Boolean;
begin
  IsEmpty := head = nil;
end;

{ Добавление элемента в конец списка }
procedure AddToEnd(value: Integer);
var
  p: PNode;
begin
  New(p);
  p^.data := value;
  p^.next := nil;
  p^.prev := tail;

  if IsEmpty then
    head := p
  else
    tail^.next := p;

  tail := p;
  WriteLn('Элемент добавлен');
end;

{ Удаление элемента по значению }
procedure DeleteByValue(value: Integer);
var
  p: PNode;
begin
  if IsEmpty then
  begin
    WriteLn('Список пуст');
    Exit;
  end;

  p := head;
  while (p <> nil) and (p^.data <> value) do
    p := p^.next;

  if p = nil then
  begin
    WriteLn('Элемент не найден');
    Exit;
  end;

  if p^.prev <> nil then
    p^.prev^.next := p^.next
  else
    head := p^.next;

  if p^.next <> nil then
    p^.next^.prev := p^.prev
  else
    tail := p^.prev;

  Dispose(p);
  WriteLn('Элемент удалён');
end;

{ Вывод списка от начала }
procedure PrintForward;
var
  p: PNode;
begin
  if IsEmpty then
  begin
    WriteLn('Список пуст');
    Exit;
  end;

  p := head;
  Write('Список: ');
  while p <> nil do
  begin
    Write(p^.data, ' ');
    p := p^.next;
  end;
  WriteLn;
end;

{ Вывод списка от конца }
procedure PrintBackward;
var
  p: PNode;
begin
  if IsEmpty then
  begin
    WriteLn('Список пуст');
    Exit;
  end;

  p := tail;
  Write('Обратный список: ');
  while p <> nil do
  begin
    Write(p^.data, ' ');
    p := p^.prev;
  end;
  WriteLn;
end;

{ Очистка списка }
procedure ClearList;
var
  p, t: PNode;//t—временная переменная для освобождения памяти
begin
  p := head;
  while p <> nil do
  begin
    t := p;//сохраняем адрес текущего элемента
    p := p^.next;// переходим к следующему элементу
    Dispose(t);//освобождаем память текущего элемента
  end;
  head := nil;
  tail := nil;
  WriteLn('Список очищен');
end;

{ Надёжный ввод целого числа }
function ReadInteger(prompt: string): Integer;
var
  s: string;
  code: Integer;
  temp: Integer; 
begin
  repeat
    Write(prompt);//выводим приглашение к вводу
    ReadLn(s);//считываем ввод как строку
    Val(s, temp, code);//преобразуем строку число
    if code <> 0 then
      WriteLn('Ошибка ввода, повторите');
  until code = 0;

  Result := temp;
end;


{ Отрисовка меню }
procedure DrawMenu;
begin
  ClrScr;
  WriteLn('ДВУСВЯЗНЫЙ СПИСОК');
  WriteLn;
  WriteLn('1. Добавить элемент');
  WriteLn('2. Удалить элемент');
  WriteLn('3. Показать список');
  WriteLn('4. Показать в обратном порядке');
  WriteLn('5. Очистить список');
  WriteLn('6. Выход');
  WriteLn;
  WriteLn('Текущий пункт: ', currentMenu);
  WriteLn('Используйте ↑ ↓, Enter — выбрать, Esc — выход');
end;

{ Выполнение пункта меню }
procedure ExecuteMenu;
var
  x: Integer;
begin
  ClrScr;
  case currentMenu of
    1: begin
         x := ReadInteger('Введите число: ');
         AddToEnd(x);
       end;
    2: begin
         x := ReadInteger('Введите число для удаления: ');
         DeleteByValue(x);//удаляется первый элемент с этим значением
       end;
    3: PrintForward;
    4: PrintBackward;
    5: ClearList;
    6: quit := True;
  end;
  WriteLn;
  WriteLn('Нажмите Enter...');
  ReadLn;
end;

{ Главная программа }
var
  k: ConsoleKeyInfo;
begin
  head := nil;
  tail := nil;

  repeat
    DrawMenu;
    k := Console.ReadKey(true);//считываем нажатую клавишу
    case k.Key of//oбработка нажатой клавиши
      ConsoleKey.UpArrow://eсли нажата стрелка вверх перемещаемся вверх
        if currentMenu > 1 then Dec(currentMenu);//уменьшаем номер пункта
      ConsoleKey.DownArrow:
        if currentMenu < 6 then Inc(currentMenu);
      ConsoleKey.Enter:
        ExecuteMenu;
      ConsoleKey.Escape:
        quit := True;
    end;

  until quit;
  ClearList;//освобождаем выделенную память
  ClrScr;//очищаем экран
  WriteLn('Работа программы завершена');
end.
