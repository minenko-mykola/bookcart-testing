using BookCart.DataAccess;
using BookCart.Models;
using Microsoft.EntityFrameworkCore;

namespace BookCart.Testing
{
    public class BookDataAccessLayerTests
    {
        [Fact]
        public void GetAllBooks_EmptyDB_ReturnsZero()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            int count = 0;
            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                //Act
                count = bookDal.GetAllBooks().Count;
            }

            //Assert
            Assert.Equal(0, count);
        }

        [Fact]
        public void GetAllBooks_FiveBooks_ReturnsFive()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            int count = 0;
            int books = 5;
            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                for (int i = 0; i < books; i++)
                {
                    context.Book.Add(new Book()
                    {
                        Title = $"Title {i}",
                        Author = $"Author {i}",
                        Category = $"Category {i}",
                        Price = 10_000 * i,
                        CoverFileName = $"CoverFileName {i}"
                    });

                    context.SaveChanges();
                }

                //Act
                count = bookDal.GetAllBooks().Count;
            }

            //Assert
            Assert.Equal(books, count);
        }

        [Fact]
        public void AddBook_ValidBook_ReturnsTrue()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                //Act
                result = bookDal.AddBook(new Book()
                {
                    Title = $"Title 1",
                    Author = $"Author 1",
                    Category = $"Category 1",
                    Price = 10_000,
                    CoverFileName = $"CoverFileName 1"
                });
                
            }

            //Assert
            Assert.True(result);
        }

        [Fact]
        public void AddBook_Duplicate_ReturnsFalse()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            Book book = new Book()
            {
                Title = $"Title 1",
                Author = $"Author 1",
                Category = $"Category 1",
                Price = 10_000,
                CoverFileName = $"CoverFileName 1"
            };

            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                context.Book.Add(book);
                context.SaveChanges();

                //Act
                result = bookDal.AddBook(book);

            }

            //Assert
            Assert.False(result);
        }

        [Fact]
        public void AddBook_NoTitle_ReturnsFalse()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                //Act
                result = bookDal.AddBook(new Book()
                {
                    Author = $"Author 1",
                    Category = $"Category 1",
                    Price = 10_000,
                    CoverFileName = $"CoverFileName 1"
                });

            }

            //Assert
            Assert.False(result);
        }

        [Fact]
        public void AddBook_NoAuthor_ReturnsFalse()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                //Act
                result = bookDal.AddBook(new Book()
                {
                    Title = $"Title 1",
                    Category = $"Category 1",
                    Price = 10_000,
                    CoverFileName = $"CoverFileName 1"
                });

            }

            //Assert
            Assert.False(result);
        }

        [Fact]
        public void AddBook_NoCategory_ReturnsFalse()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                //Act
                result = bookDal.AddBook(new Book()
                {
                    Title = $"Title 1",
                    Author = $"Author 1",
                    Price = 10_000,
                    CoverFileName = $"CoverFileName 1"
                });

            }

            //Assert
            Assert.False(result);
        }

        [Fact]
        public void AddBook_NoPrice_RetursnTrue()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                //Act
                result = bookDal.AddBook(new Book()
                {
                    Title = $"Title 1",
                    Author = $"Author 1",
                    Category = $"Category 1",
                    CoverFileName = $"CoverFileName 1"
                });
            }

            //Assert
            Assert.True(result);
        }

        [Fact]
        public void AddBook_NoCoverFileName_ReturnsFalse()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                //Act
                result = bookDal.AddBook(new Book()
                {
                    Title = $"Title 1",
                    Author = $"Author 1",
                    Category = $"Category 1",
                    Price = 10_000
                });

            }

            //Assert
            Assert.False(result);
        }

        [Fact]
        public void UpdateBook_ValidBook_ReturnsTrue()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            Book book = new Book()
            {
                Title = $"Title 1",
                Author = $"Author 1",
                Category = $"Category 1",
                Price = 10_000,
                CoverFileName = $"CoverFileName 1"
            };

            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                context.Book.Add(book);
                context.SaveChanges();

                //Act
                book.Author = "Author 2";
                result = bookDal.UpdateBook(book);

            }

            //Assert
            Assert.True(result);
        }

        [Fact]
        public void UpdateBook_NoChanges_ReturnsTrue()
        {
            //Arrange
            var options = new DbContextOptionsBuilder<BookDBContext>()
                .UseInMemoryDatabase(Guid.NewGuid().ToString())
                .Options;

            bool result;
            Book book = new Book()
            {
                Title = $"Title 1",
                Author = $"Author 1",
                Category = $"Category 1",
                Price = 10_000,
                CoverFileName = $"CoverFileName 1"
            };

            using (var context = new BookDBContext(options))
            {
                BookDataAccessLayer bookDal = new BookDataAccessLayer(context);

                context.Book.Add(book);
                context.SaveChanges();

                //Act
                result = bookDal.UpdateBook(book);

            }

            //Assert
            Assert.True(result);
        }
    }
}
