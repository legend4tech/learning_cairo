#[cfg(test)]
mod tests {
    #[derive(Drop)]
    struct Animal {
        energy: u32,
        speed: u32,
    }

    #[derive(Drop)]
    struct Robot {
        energy: u32,
        speed: u32,
    }


    trait Action<T> {
        fn new() -> T;
        fn recharge(ref self: T);
        fn upgrade(ref self: T);
    }

    impl AnimalImpl of Action<Animal> {
        fn new() -> Animal {
            Animal { energy: 50, speed: 10 }
        }

        fn recharge(ref self: Animal) {
            self.energy += 20;
        }

        fn upgrade(ref self: Animal) {
            self.speed += 20;
        }
    }

    impl RobotImpl of Action<Robot> {
        fn new() -> Robot {
            Robot { energy: 100, speed: 5 }
        }

        fn recharge(ref self: Robot) {
            self.energy += 10;
        }

        fn upgrade(ref self: Robot) {
            self.speed += 10;
        }
    }

    #[test]
    fn test_compare_identities() {
        let mut animal: Animal = AnimalImpl::new();
        let mut robot: Robot = RobotImpl::new();

        animal.recharge();
        println!("Animal energy: {}", animal.energy);
        robot.recharge();
        println!("Robot energy: {}", robot.energy);

        animal.upgrade();
        println!("Animal speed: {}", animal.speed);
        robot.upgrade();
        println!("Robot speed: {}", robot.speed);
    }
}
