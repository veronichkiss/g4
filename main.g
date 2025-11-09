package main

import (
	"fmt"
	"strings"
)

// calculateAverage вычисляет средний балл по срезу оценок
func calculateAverage(grades []int) float64 {
	if len(grades) == 0 {
		return 0.0
	}
	sum := 0
	for _, grade := range grades {
		sum += grade
	}
	return float64(sum) / float64(len(grades))
}

func main() {
	students := make(map[string][]int)

	for {
		fmt.Println("\n--- Журнал группы ---")
		fmt.Println("1. Добавить студента")
		fmt.Println("2. Показать всех студентов")
		fmt.Println("3. Показать студентов со средним баллом ниже 4.0")
		fmt.Println("4. Выйти")
		fmt.Print("Выберите действие (1-4): ")

		var choice int
		fmt.Scan(&choice)

		if choice == 4 {
			fmt.Println("Выход.")
			break
		}

		switch choice {
		case 1: //Добавить студента
			var fio []string // массив для [фамилии, имени, отчества]

			fmt.Println("Введите ФИО студента построчно: ")
			var name string

			for i := 0; i < 3; i++ { // цикл 3 раза считывает ввод (фамилии, имени, отчества)
				fmt.Scan(&name)
				fio = append(fio, name)
			}

			var fioStrings = strings.Join(fio, " ") // преобразовываю массив [фамилия, имя, отчество] в строку "Фамилия Имя Отчество"

			if _, exists := students[fioStrings]; exists {
				fmt.Println("Студент с таким ФИО уже существует.")
				continue
			}

			fmt.Print("Сколько оценок у студента? ")
			var count int
			fmt.Scan(&count)

			if count <= 0 {
				fmt.Println("Количество оценок должно быть больше 0.")
				continue
			}

			var grades []int
			fmt.Print("Введите оценки (целые числа от 1 до 5): ")
			for i := 0; i < count; i++ { // считывается только то количество цифр, которое указал пользователь в count
				var grade int
				fmt.Scan(&grade)
				grades = append(grades, grade)
			}

			students[fioStrings] = grades
			fmt.Printf("Студент %s добавлен.\n", fioStrings)

		case 2: //Показать всех студентов
			if len(students) == 0 {
				fmt.Println("Журнал пуст.")
			} else {
				fmt.Println("\nСписок всех студентов:")
				for name, grades := range students {
					average := calculateAverage(grades)
					fmt.Printf("ФИО: %s | Оценки: %v | Средний балл: %.2f\n", name, grades, average)
				}
			}

		case 3:
			fmt.Println("\nСтуденты со средним баллом ниже 4.0:")
			found := false
			for name, grades := range students {
				average := calculateAverage(grades)
				if average < 4.0 {
					fmt.Printf("ФИО: %s | Оценки: %v | Средний балл: %.2f\n", name, grades, average)
					found = true
				}
			}
			if !found {
				fmt.Println("Таких студентов нет.")
			}

		default:
			fmt.Println("Неверный выбор. Попробуйте снова.")
		}
	}
}