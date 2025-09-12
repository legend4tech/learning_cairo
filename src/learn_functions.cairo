fn square(x:u32) -> u32{
    x*x
}

fn cube (x:u32) -> u32{
    x*x*x
}

fn add_three(x: u32)-> u32 {
    return x+3;
}

fn log_number(x:u32){
    println!("This number is: {x}")
}

fn sum (a:u32, b:u32) -> u32{
  return  a+b ;
}

fn print_sum(){
    let a: u32 = 10;
    let b: u32 = 5;
    let sum: u32 = sum(a,b);
    println!("The sum of a and b is:{sum}")
}


#[cfg(test)]
mod tests{
    use super::*;

    #[test]
    fn test_square(){
        assert!( square(3) == 9)
    }

    #[test]
    fn test_cube(){
        assert!(cube(2)==8)
    }

    #[test]
    fn test_add_three(){
        assert!(add_three(2)==5)
    }

    #[test]
    fn test_log_number(){
        log_number(400)
    }

    #[test]
    fn test_print_sum(){
         print_sum()
    }

}