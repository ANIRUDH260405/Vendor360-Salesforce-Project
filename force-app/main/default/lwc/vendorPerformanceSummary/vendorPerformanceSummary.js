import { LightningElement, wire } from 'lwc';
import getPerformances from '@salesforce/apex/VendorPerformanceSummaryController.getPerformances';
import { refreshApex } from '@salesforce/apex';

const COLUMNS = [
    { label: 'Vendor', fieldName: 'vendorName', type: 'text' },
    { label: 'Quality Score', fieldName: 'Quality_Score__c', type: 'number' },
    { label: 'Delivery Rate (%)', fieldName: 'Delivery_Rate__c', type: 'number' },
    { label: 'Defect Rate (%)', fieldName: 'Defect_Rate__c', type: 'number' },
    { label: 'Total Orders', fieldName: 'Total_Orders__c', type: 'number' },
    { label: 'Performance Rating', fieldName: 'Performance_Rating__c', type: 'text' },
    { label: 'Evaluation Date', fieldName: 'Evaluation_Date__c', type: 'date' }
];

export default class VendorPerformanceSummary extends LightningElement {
    columns = COLUMNS;
    performances = [];
    error;
    isLoading = true;
    isRefreshing = false;
    wiredResult;
    selectedRating = 'All';

    ratingOptions = [
        { label: 'All Ratings', value: 'All' },
        { label: 'Excellent', value: 'Excellent' },
        { label: 'Good', value: 'Good' },
        { label: 'Average', value: 'Average' },
        { label: 'Poor', value: 'Poor' }
    ];

    @wire(getPerformances)
    wiredPerformances(result) {
        this.wiredResult = result;
        const { data, error } = result;
        this.isLoading = false;

        if (data) {
            this.performances = data.map(item => ({
                ...item,
                vendorName: item.Vendor__r ? item.Vendor__r.Name : 'Not assigned'
            }));
            this.error = undefined;
        } else if (error) {
            this.performances = [];
            this.error = error.body?.message || 'Unable to load vendor performance records.';
        }
    }

    get totalRecords() {
        return this.performances.length;
    }

    get averageQuality() {
        if (!this.totalRecords) return '0';
        const total = this.performances.reduce(
            (sum, item) => sum + (Number(item.Quality_Score__c) || 0), 0
        );
        return (total / this.totalRecords).toFixed(1);
    }

    get averageDelivery() {
        if (!this.totalRecords) return '0%';
        const total = this.performances.reduce(
            (sum, item) => sum + (Number(item.Delivery_Rate__c) || 0), 0
        );
        return (total / this.totalRecords).toFixed(1) + '%';
    }

    get excellentCount() {
        return this.performances.filter(item => item.Performance_Rating__c === 'Excellent').length;
    }

    get goodCount() {
        return this.performances.filter(item => item.Performance_Rating__c === 'Good').length;
    }

    get averageCount() {
        return this.performances.filter(item => item.Performance_Rating__c === 'Average').length;
    }

    get poorCount() {
        return this.performances.filter(item => item.Performance_Rating__c === 'Poor').length;
    }

    get excellentWidth() {
        return this.getBarWidth(this.excellentCount);
    }

    get goodWidth() {
        return this.getBarWidth(this.goodCount);
    }

    get averageWidth() {
        return this.getBarWidth(this.averageCount);
    }

    get poorWidth() {
        return this.getBarWidth(this.poorCount);
    }

    getBarWidth(count) {
        const percentage = this.totalRecords
            ? (count / this.totalRecords) * 100
            : 0;
        return `width: ${percentage}%;`;
    }

    get filteredPerformances() {
        if (this.selectedRating === 'All') {
            return this.performances;
        }
        return this.performances.filter(
            item => item.Performance_Rating__c === this.selectedRating
        );
    }

    get hasRecords() {
        return this.filteredPerformances.length > 0;
    }

    handleRatingChange(event) {
        this.selectedRating = event.detail.value;
    }

    async handleRefresh() {
        this.isRefreshing = true;
        try {
            await refreshApex(this.wiredResult);
        } catch (error) {
            this.error = error.body?.message || 'Unable to refresh performance records.';
        } finally {
            this.isRefreshing = false;
        }
    }
}