using ust.Sridhar.goud.db from '../db/datamodel';

service MyService {

    

    @UI.LineItem : [
        {Value :NODE_KEY,Label:'{i18n>NODEKEY}'},
        {Value:PO_ID,Label:'{i18n>POID}'},
        {Value:LIFECYCLE_STATUS,Label:'{i18n>LIFECYCLESTATUS}'},
        {Value:GROSS_AMOUNT,Label:'{i18n>GROSS_AMOUNT}'}
    ]

    @UI.FieldGroup#one  : {
        Data :[
            {Value :NODE_KEY,Label:'NODE_KEY'},
            {Value:PO_ID,Label:'PO_ID'},
            {Value:LIFECYCLE_STATUS,Label:'LIFECYCLE_STATUS'},
            {Value:GROSS_AMOUNT,Label:'GROSS_AMOUNT'}
        ]
        
    }

    @UI.Facets :[
        {
            $Type : 'UI.ReferenceFacet',
            Target : '@UI.FieldGroup#one'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Target : 'Items/@UI.LineItem'
        }
        
    ]
    
    @Capabilities : { Insertable:true,Deletable:true }
    @odata.draft.enabled
    @UI.SelectionFields:[NODE_KEY,PO_ID]
    entity purchaseorder as projection on db.transaction.purchaseorder;

    @UI.LineItem:[
        {Value:NODE_KEY,Label:'NODE_KEY'},
        {Value:PO_ITEM_POS,Label:'PO_ITEM_POS'},
        {Value:PRODUCT_GUID_NODE_KEY,Label:'PRODUCT_GUID_NODE_KEY'},
        {Value:CURRENCY_code,Label:'CURRENCY_code'}
    ]
    entity poitems as projection on db.transaction.poitems;

}