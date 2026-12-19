import { LightningElement, wire } from 'lwc';
import getInventories from '@salesforce/apex/BizSphereInventoryLwcController.getInventories';

const COLUMNS = [
    { label: 'Product Name', fieldName: 'productName', type: 'text' },
    { label: 'Available Quantity', fieldName: 'Quantity_Available__c', type: 'number' },
    { label: 'Reorder Level', fieldName: 'Reorder_Level__c', type: 'number' },
    { label: 'Stock Status', fieldName: 'Stock_Status__c', type: 'text' }
];

export default class BizSphereInventoryManager extends LightningElement {
    inventories = [];
    filteredInventories = [];
    columns = COLUMNS;
    selectedStatus = 'All';
    isLoading = true;
    error;

    statusOptions = [
        { label: 'All', value: 'All' },
        { label: 'In Stock', value: 'In Stock' },
        { label: 'Low Stock', value: 'Low Stock' },
        { label: 'Out of Stock', value: 'Out of Stock' }
    ];

    @wire(getInventories)
    wiredInventories({ data, error }) {
        this.isLoading = false;

        if (data) {
            this.inventories = data.map(inventory => ({
                ...inventory,
                productName: inventory.Product__r?.Name || '—'
            }));

            this.filterInventories();
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.inventories = [];
            this.filteredInventories = [];
        }
    }

    handleStatusChange(event) {
        this.selectedStatus = event.detail.value;
        this.filterInventories();
    }

    filterInventories() {
        if (this.selectedStatus === 'All') {
            this.filteredInventories = [...this.inventories];
        } else {
            this.filteredInventories = this.inventories.filter(
                inventory => inventory.Stock_Status__c === this.selectedStatus
            );
        }
    }

    get hasInventories() {
        return this.filteredInventories.length > 0;
    }

    get errorMessage() {
        return this.error?.body?.message || 'Unable to load inventory.';
    }
}