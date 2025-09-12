#[cfg(test)]
mod tests {
    #[derive(Drop)]
    struct Book {
        title: felt252,
        page: u32,
    }

    fn take_title(book: Book) -> felt252 {
        book.title
    }

    #[test]
    fn test_take_title() {
        let book = Book { title: 'Legend', page: 30 };

        let person: felt252 = take_title(book);

        println!("The title is {person}")
    }

    fn return_title_and_book(book: Book) -> (felt252, Book) {
        (book.title, book)
    }


    #[test]
    fn test_return_title_and_book() {
        let book = Book { title: 'Legend', page: 30 };

        let (title, book) = return_title_and_book(book);

        println!("The title is {title}");
        assert!(book.page == 30);
    }


    fn read_pages_with_snapshot(book: @Book) -> u32 {
        *book.page
    }

    #[test]
    fn test_read_pages_with_snapshot() {
        let book = Book { title: 'Legend', page: 30 };
        let person: u32 = read_pages_with_snapshot(@book);
        println!("page is {}", person);

        assert!(book.title == 'Legend');
    }
}
