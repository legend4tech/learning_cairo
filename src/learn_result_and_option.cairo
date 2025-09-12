
fn find_even(x: u32)-> Option<u32> {
    if x % 2 == 0 {
        Option::Some(x) 
    } else{
        Option::None
    }
}

fn safe_divide(a: u32, b: u32) -> Result<u32, ByteArray> {
    if b == 0 {
        Result::Err("can't divide by zero")
    }else{
        Result::Ok(a/ b)
    }
}






#[cfg(test)]

mod tests{

    use super::*;

    use super::safe_divide;
use core::result;

#[test]

   fn test_find_even(){
    assert!(find_even(4).is_some())

    assert!(find_even(3).unwrap_or(1) == 1)

    }

    #[test]
    fn test_safe_divide(){
        let result = safe_divide(10,0);
        assert!(result.is_err())
        
            match result {
        Result::Err(_) => assert!(true),
        Result::Ok(_) => assert!(false)
    }
    }
}