using ModuleService as service from '../../srv/itm-services';
using from '../../db/itm';

annotate service.Modules with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'name',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Label : 'text',
                Value : text,
            },
            {
                $Type : 'UI.DataField',
                Label : 'textShort',
                Value : textShort,
            },
            {
                $Type : 'UI.DataField',
                Label : 'tags',
                Value : tags,
            },
            {
                $Type : 'UI.DataField',
                Label : 'price',
                Value : price,
            },
            {
                $Type : 'UI.DataField',
                Label : 'lessons',
                Value : lessons,
            },
            {
                $Type : 'UI.DataField',
                Label : 'tasks',
                Value : tasks,
            },
            {
                $Type : 'UI.DataField',
                Label : 'files',
                Value : files,
            },
            {
                $Type : 'UI.DataField',
                Label : 'difficulty_code',
                Value : difficulty_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'length',
                Value : length,
            },
            {
                $Type : 'UI.DataField',
                Label : 'xp',
                Value : xp,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status_code',
                Value : status_code,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Module Content',
            ID : 'ModuleContent',
            Target : 'items/@UI.LineItem#ModuleContent',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : code2,
            Label : '{i18n>Code}',
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Name}',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Value : category.name,
            Label : '{i18n>Category}',
        },
        {
            $Type : 'UI.DataFieldForAnnotation',
            Target : '@UI.DataPoint#difficulty_code',
        },
        {
            $Type : 'UI.DataField',
            Value : textShort,
            Label : '{i18n>ShortText}',
        },
        {
            $Type : 'UI.DataField',
            Value : status_code,
        },
    ],
    UI.SelectionFields : [
        name,
        difficulty_code,
        category_ID,
        status_code,
    ],
    UI.DataPoint #difficulty_code : {
        Value : difficulty_code,
        Visualization : #Rating,
        TargetValue : 5,
    },
    UI.SelectionPresentationVariant #table : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
    },
);

annotate service.Modules with {
    category @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Categories',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : category_ID,
                    ValueListProperty : 'ID',
                },
            ],
        },
        Common.Label : '{i18n>Category}',
        Common.ValueListWithFixedValues : true,
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextOnly,
        Common.ExternalID : category.name,
    )
};

annotate service.Modules with {
    name @Common.Label : '{i18n>Name}'
};

annotate service.Categories with @(
    UI.PresentationVariant #vh_Modules_category : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : name,
                Descending : false,
            },
        ],
    }
);

annotate service.Categories with {
    name @(
        Common.Label : 'category/name',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Categories',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Categories with {
    code @(
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Modules with {
    difficulty @(
        Common.Label : '{i18n>Difficulty}',
        Common.ValueListWithFixedValues : true,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Difficulty',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : difficulty_code,
                    ValueListProperty : 'code',
                },
            ],
            PresentationVariantQualifier : 'vh_Modules_difficulty',
        },
    )
};

annotate service.Difficulty with {
    code @(
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Difficulty with @(
    UI.PresentationVariant #vh_Modules_difficulty : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : code,
                Descending : false,
            },
        ],
    }
);

annotate service.Modules with {
    status @(
        Common.Label : '{i18n>Status}',
        Common.ValueListWithFixedValues : true,
        )
};

annotate service.ModuleItems with @(
    UI.LineItem #ModuleContent : [
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : lesson.name,
            Label : 'Lesson Name',
        },
    ]
);

annotate service.Status with {
    code @(
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextFirst,
    )
};

