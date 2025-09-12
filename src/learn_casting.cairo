#[cfg(test)]

mod tests{

    #[test]
    fn casts_signed_to_unsigned_integer(){
        let a: i16 = -5;
        let b: u8 = a.try_into().unwrap_or(0);

        assert!(b == 0_u8);
    }

    #[test]
    fn casts_large_num(){
        let a: u128 = 340282366920938463463374607431768211453;
        let b:u32=a.try_into().unwrap_or(4294967295);
                assert!(b == 4294967295_u32);

    }

    #[test]
    fn mixing_signed_unsigned_casts(){
        let a: i32 = 200;
        assert!(a.try_into().unwrap() == 200_u8);

    }
}