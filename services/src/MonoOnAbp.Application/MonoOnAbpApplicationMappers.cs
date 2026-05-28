using Riok.Mapperly.Abstractions;
using Volo.Abp.Mapperly;
using MonoOnAbp.Books;

namespace MonoOnAbp;

[Mapper(RequiredMappingStrategy = RequiredMappingStrategy.Target)]
public partial class MonoOnAbpBookToBookDtoMapper : MapperBase<Book, BookDto>
{
    public override partial BookDto Map(Book source);

    public override partial void Map(Book source, BookDto destination);
}

[Mapper(RequiredMappingStrategy = RequiredMappingStrategy.Target)]
public partial class MonoOnAbpCreateUpdateBookDtoToBookMapper : MapperBase<CreateUpdateBookDto, Book>
{
    public override partial Book Map(CreateUpdateBookDto source);

    public override partial void Map(CreateUpdateBookDto source, Book destination);
}
