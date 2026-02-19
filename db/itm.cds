using { cuid, managed, sap.common.CodeList } from '@sap/cds/common';
namespace itm; 

/**
 * Modules in IT metamorphosis
 */
entity Modules : managed {
    key ID      : Integer;
    code2       : String(16);
    category    : Association to Categories; 
    items       : Composition of many ModuleItems on items.module = $self;
    name        : String(255);
    text        : String;
    textShort   : String;
    tags        : String;
    price       : String;
    lessons     : String;
    tasks       : String;
    files       : String;
    difficulty  : Association to Difficulty default 0;
    length      : String;
    xp          : String;
    status      : Association to Status default 5;
}

/**
 * Module Items in IT metamorphosis
 */
 
entity ModuleItems : managed {
    key ID      : Integer;
    code        : Integer;
    module      : Association to Modules;
    lesson      : Association to Lessons;
    task        : String;
    order       : String;
    status      : Association to Status default 5;
}

/**
 * Lessons in IT metamorphosis
 */

entity Lessons : managed {
    key ID      : Integer;
    category    : Association to Categories; 
    code        : String(16);
    name        : String(255);
    textShort   : String;
    text        : String;
    tags        : String;
    difficulty  : Association to Difficulty;
    xp          : String;
    length      : String;
    price       : String;
    status      : Association to Status default 5;
}

/**
 * Categories for the different Lessons
 */

entity Categories : managed {
    key ID      : Integer;
    locale      : String(16);
    code2        : String(16);
    parentId    : String(16);
    name        : String(255);
    textShort   : String;
    text        : String;
    sequence    : String(16);
    status      : Association to Status default 5;
    
}

/**
 * Status of the records
 */
entity Status : CodeList {
    key code: Integer enum {
        deleted = -1;
        new = 1;
        draft = 5;
        active = 50; 
        complete = 90; 
        archived = 100;
    }
    criticality : Integer;
};

/**
 * Status of the records
 */
entity Difficulty : CodeList {
    key code: Integer enum {
        na = 0;
        easy = 1;
        moderate = 2; 
        hard = 3; 
        harder = 4;
        master = 5;
    }
    name: String;
    descr: String;

};

