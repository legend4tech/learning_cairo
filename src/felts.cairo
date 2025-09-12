#[cfg(test)]
mod tests{

    #[test]
    fn test_implicit_vs_explicit(){
        let a =5;
        let b:felt252 =5;
assert!(a==b);
   }

    #[test]
    fn test_math(){
        let a:felt252 = 4;
        let b:felt252 = 2;
        assert!(a+b == 6);
        assert!(a-b == 2);
        assert!(a*b == 8);
        // assert!(a/b == 2);
        // assert!(a% b == 0);
    }

//     #[test]
//     #[should_panic]
//     fn test_overflow_felt_should_panic(){
//         let p_div_by_ten:felt252 = 361850278866613121369732278309507010562310721533159669997309205613587202048;
//         p_div_by_ten*100;
// }

#[test]
    #[should_panic]
    fn test_overflow_u256_felt_should_panic(){
//    2^256 = 115792089237316195423570985008687907853269984665640564039457584007913129639935;
   let max_u256:u256 = 115792089237316195423570985008687907853269984665640564039457584007913129639935;
    max_u256*100;
    }

    #[test]
    fn test_short_string(){
        let short_string: felt252 ='a';
        assert!(short_string == 97);
    }

    #[test]
    fn test_byte_array(){
        let byte_array: ByteArray = "No limit of the size of this string";
        assert!(byte_array.len() == 35);
    }
}