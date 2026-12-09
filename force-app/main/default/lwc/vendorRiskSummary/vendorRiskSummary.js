import { LightningElement, wire } from 'lwc';
import getRiskAssessments from '@salesforce/apex/VendorRiskSummaryController.getRiskAssessments';
import { refreshApex } from '@salesforce/apex';

const COLUMNS = [
    { label: 'Vendor', fieldName: 'vendorName', type: 'text' },
    { label: 'Risk Score', fieldName: 'Risk_Score__c', type: 'number' },
    { label: 'Risk Level', fieldName: 'Risk_Level__c', type: 'text' },
    { label: 'Assessment Date', fieldName: 'Assessment_Date__c', type: 'date' }
];

export default class VendorRiskSummary extends LightningElement {
    columns = COLUMNS;
    assessments = [];
    error;
    isLoading = true;
    isRefreshing = false;
    wiredResult;
    selectedRisk = 'All';

    riskOptions = [
        { label: 'All Risks', value: 'All' },
        { label: 'Critical', value: 'Critical' },
        { label: 'High', value: 'High' },
        { label: 'Medium', value: 'Medium' },
        { label: 'Low', value: 'Low' }
    ];

    @wire(getRiskAssessments)
    wiredAssessments(result) {
        this.wiredResult = result;
        const { data, error } = result;
        this.isLoading = false;

        if (data) {
            this.assessments = data.map(item => ({
                ...item,
                vendorName: item.Vendor__r ? item.Vendor__r.Name : 'Not assigned'
            }));
            this.error = undefined;
        } else if (error) {
            this.assessments = [];
            this.error = error.body?.message || 'Unable to load risk assessments.';
        }
    }

    get totalRecords() {
        return this.assessments.length;
    }

    get criticalCount() {
        return this.assessments.filter(item => item.Risk_Level__c === 'Critical').length;
    }

    get highCount() {
        return this.assessments.filter(item => item.Risk_Level__c === 'High').length;
    }

    get mediumCount() {
        return this.assessments.filter(item => item.Risk_Level__c === 'Medium').length;
    }

    get lowCount() {
        return this.assessments.filter(item => item.Risk_Level__c === 'Low').length;
    }

    get filteredAssessments() {
        if (this.selectedRisk === 'All') {
            return this.assessments;
        }

        return this.assessments.filter(
            item => item.Risk_Level__c === this.selectedRisk
        );
    }

    get hasRecords() {
        return this.filteredAssessments.length > 0;
    }

    handleRiskChange(event) {
        this.selectedRisk = event.detail.value;
    }

    async handleRefresh() {
        this.isRefreshing = true;
        try {
            await refreshApex(this.wiredResult);
        } catch (error) {
            this.error = error.body?.message || 'Unable to refresh risk assessments.';
        } finally {
            this.isRefreshing = false;
        }
    }
}