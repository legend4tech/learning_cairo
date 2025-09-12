#[cfg(test)]
mod tests {
    #[derive(Drop)]
    struct Car {
        model: felt252,
        mileage: u32,
    }

    fn increases_mileage_take_ownership(mut car: Car) {
        car.mileage += 1000;
    }


    #[test]
    fn test_increases_mileage_take_ownership() {
        let car = Car { model: 'Benz', mileage: 300 };
        increases_mileage_take_ownership(car);
    }


    fn increases_mileage_return_ownership(mut car: Car) -> Car {
        car.mileage += 1000;
        car
    }


    #[test]
    fn test_increases_mileage_return_ownership() {
        let car = Car { model: 'Benz', mileage: 300 };
        let myCar = increases_mileage_return_ownership(car);
        assert!(myCar.mileage == 1300)
    }


    fn increases_mileage_refrence(ref car: Car) {
        car.mileage += 1000;
    }

    #[test]
    fn test_increases_mileage_refrence() {
        let mut car = Car { model: 'Benz', mileage: 300 };
        increases_mileage_refrence(ref car);
        println!("car milleage is {}", car.mileage);
        assert!(car.mileage == 1300)
    }
}
