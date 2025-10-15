using CatalogService from './cat-service';

annotate CatalogService.Books with @(
    UI: {
        // Define the columns for the main list report table
        LineItem: [
            { Value: title },
            { Value: author.name, Label: 'Author' },
            { Value: genre.name, Label: 'Genre' },
            { Value: stock },
            { Value: price }
        ],
        // Define the fields that appear in the "Create" and "Edit" forms
        FieldGroup#Main: {
            Data: [
                { Value: title },
                { Value: author_ID, Label: 'Author' },
                { Value: genre_ID, Label: 'Genre' },
                { Value: stock },
                { Value: price },
                { Value: currency_code, Label: 'Currency' }
            ]
        },
        // Configure the main screen and the object page
        HeaderInfo: {
            TypeName: 'Book',
            TypeNamePlural: 'Books',
            Title: { Value: title },
            Description: { Value: author.name }
        },
    }
);
