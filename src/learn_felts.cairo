#[cfg(test)]

mod tests{

#[test]
    fn convert_short_string(){
        let short_string ='z';
        assert!(short_string == 122);
    }

    #[test]
    fn byte_array(){
        let byte_array:ByteArray ="legend4tech";
        assert!(byte_array.len() == 11);
    }
}