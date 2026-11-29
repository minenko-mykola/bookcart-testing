using BookCart.Dto;
using BookCart.Models;
using System.Collections.Generic;

namespace BookCart.Interfaces
{
    public interface IBookService
    {
        List<Book> GetAllBooks();
        bool AddBook(Book book);
        bool UpdateBook(Book book);
        Book GetBookData(int bookId);
        string DeleteBook(int bookId);
        List<Categories> GetCategories();
        List<Book> GetSimilarBooks(int bookId);
        List<CartItemDto> GetBooksAvailableInCart(string cartId);
        List<Book> GetBooksAvailableInWishlist(string wishlistID);
    }
}
