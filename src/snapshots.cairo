#[cfg(test)]
mod tests {
    #[derive(Drop)]
    struct Person {
        height: u32,
        age: u32,
    }


    fn get_age(person: Person) -> u32 {
        person.age
    }

    #[test]
    fn test_get_age() {
        let person = Person { height: 100, age: 30 };
        let age: u32 = get_age(person);
        print!("The age is: {age}");
        // assert!(person.age == 30); // ownerhip moved
    }

    fn get_age_return_ownership(person: Person) -> (u32, Person) {
        (person.age, person)
    }

    #[test]
    fn test_get_age_return_ownership() {
        let person = Person { height: 180, age: 30 };
        let (age, person) = get_age_return_ownership(person);
        print!("The age is: {age}");
        assert!(person.age == 30); // ownership returned
    }

    fn get_age_with_snapshot(person: @Person) -> u32 {
        *person.age
    }

    #[test]
    fn test_get_age_with_snapshot() {
        let person = Person { height: 180, age: 30 };
        let age = get_age_with_snapshot(@person);
        assert!(age == 30);
        println!("age is {}", person.age);
    }
}
