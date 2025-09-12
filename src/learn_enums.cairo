#[cfg(test)]
mod tests {
    mod learn_enums {
        #[derive(PartialEq, Drop)]
        struct Student {
            name: felt252,
            age: u32,
            grade: u8,
        }

        #[derive(PartialEq, Drop)]
        enum SchoolError {
            TooYoung: Student,
            InvalidGrade: Student,
        }

        fn enroll_student(student: Student) -> Result<Student, SchoolError> {
            if student.age < 5 {
                return Err(SchoolError::TooYoung(student));
            } else if student.grade < 1 {
                return Err(SchoolError::InvalidGrade(student));
            } else {
                return Ok(student);
            }
        }

        #[test]
        fn test_enroll_student() {
            let student = Student { name: 'legend', age: 7, grade: 3 };
            let result = enroll_student(student);
            assert!(result.is_ok(), "age not ok");
        }

        #[test]
        fn test_enroll_student_no_grade() {
            let student = Student { name: 'legend', age: 7, grade: 0 };
            let result = enroll_student(student);

            // Check the error is the expected one
            match result {
                Err(SchoolError::InvalidGrade(stu)) => {
                    println!("Pls Enroll your child we only accept grade 1 upward");
                    assert!(stu.grade == 0);
                },
                _ => assert!(false, "Expected InvalidGrade error"),
            }
        }
    }
}
