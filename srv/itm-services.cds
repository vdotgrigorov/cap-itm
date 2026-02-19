using { itm as itm} from '../db/itm';
/**
 * Module service
 */
service ModuleService { 
    entity Modules as projection on itm.Modules {
        *,
        items
    };
    entity Lessons as projection on itm.Lessons;
    entity ModuleItems as projection on itm.ModuleItems;
    entity Categories as projection on itm.Categories;
}