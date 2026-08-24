<template>
    <AppLayout title="Monthly Payments" subtitle="Track and manage monthly payments for active Green Signal customers">
        
        <!-- Summary KPI Metrics Cards -->
        <div class="metrics-grid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px; margin-bottom: 24px;">
            <div class="metric-card" style="background: var(--bg-card, #1e293b); border: 1px solid var(--border-color, #334155); border-radius: 12px; padding: 20px; display: flex; align-items: center; gap: 16px;">
                <div style="width: 48px; height: 48px; border-radius: 12px; background: rgba(34, 197, 94, 0.15); color: #4ade80; display: flex; align-items: center; justify-content: center;">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><path d="M12 8v8M8 12h8"></path></svg>
                </div>
                <div>
                    <div style="font-size: 0.78rem; text-transform: uppercase; color: var(--text-muted, #94a3b8); letter-spacing: 0.5px; font-weight: 600;">Green Clients</div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: #4ade80; margin-top: 2px;">{{ summary.totalGreenClients }}</div>
                </div>
            </div>

            <div class="metric-card" style="background: var(--bg-card, #1e293b); border: 1px solid var(--border-color, #334155); border-radius: 12px; padding: 20px; display: flex; align-items: center; gap: 16px;">
                <div style="width: 48px; height: 48px; border-radius: 12px; background: rgba(99, 102, 241, 0.15); color: #818cf8; display: flex; align-items: center; justify-content: center;">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"></line><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path></svg>
                </div>
                <div>
                    <div style="font-size: 0.78rem; text-transform: uppercase; color: var(--text-muted, #94a3b8); letter-spacing: 0.5px; font-weight: 600;">Total Collected ({{ selectedMonth }})</div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: #818cf8; margin-top: 2px;">৳{{ formatMoney(summary.totalCollected) }}</div>
                </div>
            </div>

            <div class="metric-card" style="background: var(--bg-card, #1e293b); border: 1px solid var(--border-color, #334155); border-radius: 12px; padding: 20px; display: flex; align-items: center; gap: 16px;">
                <div style="width: 48px; height: 48px; border-radius: 12px; background: rgba(34, 197, 94, 0.15); color: #22c55e; display: flex; align-items: center; justify-content: center;">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path><polyline points="22 4 12 14.01 9 11.01"></polyline></svg>
                </div>
                <div>
                    <div style="font-size: 0.78rem; text-transform: uppercase; color: var(--text-muted, #94a3b8); letter-spacing: 0.5px; font-weight: 600;">Paid Clients</div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: #22c55e; margin-top: 2px;">{{ summary.paidClientsCount }}</div>
                </div>
            </div>

            <div class="metric-card" style="background: var(--bg-card, #1e293b); border: 1px solid var(--border-color, #334155); border-radius: 12px; padding: 20px; display: flex; align-items: center; gap: 16px;">
                <div style="width: 48px; height: 48px; border-radius: 12px; background: rgba(239, 68, 68, 0.15); color: #f87171; display: flex; align-items: center; justify-content: center;">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                </div>
                <div>
                    <div style="font-size: 0.78rem; text-transform: uppercase; color: var(--text-muted, #94a3b8); letter-spacing: 0.5px; font-weight: 600;">Pending Payments</div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: #f87171; margin-top: 2px;">{{ summary.pendingClientsCount }}</div>
                </div>
            </div>
        </div>

        <!-- Filter Toolbar -->
        <section class="filter-toolbar" style="margin-bottom: 24px;">
            <!-- 1. Month Picker Filter -->
            <div class="filter-item">
                <label class="form-label" style="font-weight: 700; color: var(--color-indigo, #6366f1);">📅 Payment Month</label>
                <input 
                    type="month" 
                    v-model="filters.month_year" 
                    @change="handleFilterChange"
                    class="form-input"
                    style="border-color: var(--color-indigo, #6366f1); font-weight: 600;"
                />
            </div>

            <div class="filter-item">
                <label class="form-label">Search keywords</label>
                <input 
                    type="text" 
                    v-model="filters.search" 
                    @input="handleFilterChange"
                    placeholder="Name, phone, store..." 
                    class="form-input"
                />
            </div>

            <div class="filter-item">
                <label class="form-label">Payment Status</label>
                <select v-model="filters.payment_status" @change="handleFilterChange" class="form-select">
                    <option :value="null">All Statuses</option>
                    <option value="paid">✅ Paid</option>
                    <option value="pending">⏳ Pending</option>
                    <option value="partial">🟡 Partial</option>
                </select>
            </div>

            <div class="filter-item">
                <label class="form-label">Project Type</label>
                <select v-model="filters.category_id" @change="handleFilterChange" class="form-select">
                    <option :value="null">All Categories</option>
                    <option v-for="cat in categories" :key="cat.id" :value="cat.id">
                        {{ cat.name }}
                    </option>
                </select>
            </div>

            <div class="filter-item">
                <label class="form-label">District</label>
                <select v-model="filters.district_id" class="form-select">
                    <option :value="null">All Districts</option>
                    <option v-for="dist in districts" :key="dist.id" :value="dist.id">
                        {{ dist.name }}
                    </option>
                </select>
            </div>

            <div class="filter-item">
                <label class="form-label">Thana</label>
                <select v-model="filters.thana_id" :disabled="!filters.district_id" class="form-select">
                    <option :value="null">All Thanas</option>
                    <option v-for="th in thanas" :key="th.id" :value="th.id">
                        {{ th.name }}
                    </option>
                </select>
            </div>

            <div class="filter-item">
                <label class="form-label">Area</label>
                <SearchableSelect 
                    v-model="filters.area_id" 
                    :options="areas"
                    placeholder="All Areas"
                    :disabled="!filters.thana_id"
                    @change="handleFilterChange"
                />
            </div>

            <button @click="resetFilters" class="btn btn-secondary" style="height: 46px; margin-top: auto;">
                Reset
            </button>
        </section>

        <!-- Data Grid -->
        <div class="panel">
            <div class="table-container" v-if="reports.data.length > 0">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Customer & Store</th>
                            <th>Phone Number</th>
                            <th>Location</th>
                            <th>Category</th>
                            <th style="text-align: center;">Month Status</th>
                            <th style="text-align: right;">Amount</th>
                            <th style="text-align: center; width: 170px;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <template v-for="report in reports.data" :key="report.id">
                            <tr>
                                <td>
                                    <div style="font-weight: 600; font-size: 0.95rem; display: flex; align-items: center; gap: 6px;">
                                        {{ report.customer_name }}
                                        <span class="status-signal green" style="padding: 2px 6px; font-size: 0.65rem;">GREEN</span>
                                    </div>
                                    <div style="font-size: 0.8rem; color: var(--text-secondary); margin-top: 2px;">
                                        🏢 {{ report.store_or_organization_name }}
                                        <span v-if="report.customer_designation" style="color: var(--text-muted);">({{ report.customer_designation.name }})</span>
                                    </div>
                                </td>
                                <td style="font-weight: 600; color: var(--color-accent);">
                                    {{ report.phone_number }}
                                </td>
                                <td>
                                    <div style="font-size: 0.85rem;">
                                        📍 {{ report.area?.name || 'N/A' }}, {{ report.area?.thana?.name || '' }}
                                    </div>
                                </td>
                                <td>
                                    <span class="badge badge-secondary">{{ report.category?.name || 'N/A' }}</span>
                                </td>
                                <td style="text-align: center;">
                                    <template v-with="{ monthPayment: getMonthPayment(report, selectedMonth) }">
                                        <span 
                                            v-if="getMonthPayment(report, selectedMonth)?.payment_status === 'paid'" 
                                            class="payment-badge paid"
                                        >
                                            ✅ PAID
                                        </span>
                                        <span 
                                            v-else-if="getMonthPayment(report, selectedMonth)?.payment_status === 'partial'" 
                                            class="payment-badge partial"
                                        >
                                            🟡 PARTIAL
                                        </span>
                                        <span 
                                            v-else 
                                            class="payment-badge pending"
                                        >
                                            ⏳ PENDING
                                        </span>
                                    </template>
                                </td>
                                <td style="text-align: right; font-weight: 700;">
                                    <div v-if="getMonthPayment(report, selectedMonth)">
                                        <span style="color: #4ade80;">৳{{ formatMoney(getMonthPayment(report, selectedMonth).amount) }}</span>
                                        <div style="font-size: 0.72rem; color: var(--text-muted); font-weight: normal; margin-top: 2px;">
                                            via {{ getMonthPayment(report, selectedMonth).payment_method?.toUpperCase() }}
                                        </div>
                                    </div>
                                    <span v-else style="color: var(--text-muted); font-weight: normal;">-</span>
                                </td>
                                <td style="text-align: center;">
                                    <div style="display: flex; gap: 6px; justify-content: center; align-items: center;">
                                        <button 
                                            @click="openPaymentModal(report)" 
                                            class="btn btn-primary"
                                            style="padding: 5px 10px; font-size: 0.75rem; display: inline-flex; align-items: center; gap: 4px;"
                                            title="Record/Edit Payment for this customer"
                                        >
                                            💳 Pay
                                        </button>
                                        <button 
                                            v-if="report.monthly_payments && report.monthly_payments.length > 0"
                                            @click="toggleHistory(report.id)"
                                            class="btn btn-secondary"
                                            style="padding: 5px 10px; font-size: 0.75rem;"
                                            title="Toggle Payment History"
                                        >
                                            📜 {{ expandedHistory[report.id] ? 'Hide' : 'History' }}
                                        </button>
                                    </div>
                                </td>
                            </tr>

                            <!-- Expanded Payment History Drawer -->
                            <tr v-if="expandedHistory[report.id]">
                                <td colspan="7" style="background-color: rgba(99, 102, 241, 0.04); padding: 18px 30px; border-bottom: 1px solid var(--border-color);">
                                    <div style="font-weight: 600; font-size: 0.88rem; color: var(--color-indigo, #6366f1); margin-bottom: 12px; display: flex; align-items: center; gap: 6px;">
                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"></line><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path></svg>
                                        Payment History Records for {{ report.customer_name }} ({{ report.phone_number }})
                                    </div>

                                    <div v-if="report.monthly_payments && report.monthly_payments.length > 0" style="display: flex; flex-direction: column; gap: 8px; max-width: 850px;">
                                        <div 
                                            v-for="pm in report.monthly_payments" 
                                            :key="pm.id"
                                            style="display: flex; justify-content: space-between; align-items: center; background: rgba(15, 23, 42, 0.7); border: 1px solid var(--border-color); border-radius: 8px; padding: 10px 16px; flex-wrap: wrap; gap: 10px;"
                                        >
                                            <div style="display: flex; align-items: center; gap: 12px;">
                                                <span style="font-weight: 700; color: var(--color-indigo-light, #818cf8); font-size: 0.9rem;">
                                                    📅 Month: {{ pm.month_year }}
                                                </span>
                                                <span :class="['payment-badge', pm.payment_status]">
                                                    {{ pm.payment_status?.toUpperCase() }}
                                                </span>
                                            </div>

                                            <div style="display: flex; align-items: center; gap: 16px;">
                                                <div style="text-align: right;">
                                                    <div style="font-weight: 700; color: #4ade80; font-size: 0.95rem;">
                                                        ৳{{ formatMoney(pm.amount) }}
                                                    </div>
                                                    <div style="font-size: 0.75rem; color: var(--text-muted);">
                                                        Method: <strong>{{ pm.payment_method?.toUpperCase() }}</strong>
                                                        <span v-if="pm.reference_no"> (Trx: {{ pm.reference_no }})</span>
                                                    </div>
                                                </div>

                                                <div style="font-size: 0.78rem; color: var(--text-muted); border-left: 1px solid var(--border-color); padding-left: 12px;">
                                                    <div>Date: {{ formatDate(pm.payment_date) }}</div>
                                                    <div>By: <strong>{{ pm.user?.name || 'Officer' }}</strong></div>
                                                </div>

                                                <button 
                                                    @click="deletePayment(pm.id)" 
                                                    style="background: none; border: none; color: #f87171; cursor: pointer; padding: 4px;"
                                                    title="Delete payment record"
                                                >
                                                    🗑️
                                                </button>
                                            </div>
                                        </div>
                                    </div>

                                    <div v-else style="color: var(--text-muted); font-size: 0.85rem; font-style: italic;">
                                        No payment history entries found for this customer.
                                    </div>
                                </td>
                            </tr>
                        </template>
                    </tbody>
                </table>
            </div>

            <!-- Empty State -->
            <div v-else style="text-align: center; padding: 60px; color: var(--text-secondary);">
                <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="margin-bottom: 12px; opacity: 0.5;"><circle cx="12" cy="12" r="10"></circle><line x1="8" y1="12" x2="16" y2="12"></line></svg>
                <p style="font-size: 0.95rem; font-weight: 600;">No Green signal customer records found.</p>
                <p style="font-size: 0.82rem; color: var(--text-muted); margin-top: 4px;">Adjust filters or select a different month.</p>
            </div>
        </div>

        <!-- Pagination Controls -->
        <div class="pagination" v-if="reports.links.length > 3">
            <template v-for="(link, key) in reports.links" :key="key">
                <div v-if="link.url === null" class="page-link disabled" v-html="link.label"></div>
                <Link 
                    v-else 
                    :href="link.url" 
                    :class="['page-link', { active: link.active }]" 
                    v-html="link.label"
                />
            </template>
        </div>

        <!-- Record Payment Modal Popup -->
        <div v-if="activePaymentCustomer" class="modal-backdrop" @click.self="closePaymentModal">
            <div class="modal-card" style="max-width: 540px;">
                <div class="modal-header">
                    <div>
                        <h4 class="modal-title" style="display: flex; align-items: center; gap: 8px;">
                            💳 Record Monthly Payment
                        </h4>
                        <div style="font-size: 0.83rem; color: var(--text-secondary); margin-top: 2px;">
                            For <strong>{{ activePaymentCustomer.customer_name }}</strong> ({{ activePaymentCustomer.phone_number }})
                        </div>
                    </div>
                    <button type="button" class="btn-close" @click="closePaymentModal">&times;</button>
                </div>

                <form @submit.prevent="submitPayment">
                    <div class="modal-body">
                        <!-- Customer Info Box -->
                        <div class="modal-info-box">
                            <div>🏢 <strong>Store:</strong> {{ activePaymentCustomer.store_or_organization_name }}</div>
                            <div>📍 <strong>Location:</strong> {{ activePaymentCustomer.area?.name || 'N/A' }}</div>
                        </div>

                        <div class="modal-form-row">
                            <!-- Payment Month -->
                            <div class="form-group" style="margin-bottom: 0;">
                                <label class="form-label">Payment Month *</label>
                                <input 
                                    type="month" 
                                    v-model="paymentForm.month_year" 
                                    class="form-input" 
                                    required
                                />
                            </div>

                            <!-- Payment Date -->
                            <div class="form-group" style="margin-bottom: 0;">
                                <label class="form-label">Payment Date *</label>
                                <input 
                                    type="date" 
                                    v-model="paymentForm.payment_date" 
                                    class="form-input" 
                                    required
                                />
                            </div>
                        </div>

                        <div class="modal-form-row">
                            <!-- Amount -->
                            <div class="form-group" style="margin-bottom: 0;">
                                <label class="form-label">Amount (৳) *</label>
                                <input 
                                    type="number" 
                                    step="0.01"
                                    min="0"
                                    v-model="paymentForm.amount" 
                                    placeholder="e.g. 5000"
                                    class="form-input" 
                                    required
                                />
                            </div>

                            <!-- Payment Status -->
                            <div class="form-group" style="margin-bottom: 0;">
                                <label class="form-label">Payment Status *</label>
                                <select v-model="paymentForm.payment_status" class="form-select" required>
                                    <option value="paid">✅ Paid (Full)</option>
                                </select>
                            </div>
                        </div>

                        <div class="modal-form-row">
                            <!-- Payment Method -->
                            <div class="form-group" style="margin-bottom: 0;">
                                <label class="form-label">Payment Method *</label>
                                <select v-model="paymentForm.payment_method" class="form-select" required>
                                    <option value="cash">💵 Cash</option>
                                    <option value="bkash">📱 bKash</option>
                                    <option value="nagad">📱 Nagad</option>
                                    <option value="bank">🏦 Bank Transfer</option>
                                    <option value="other">অন্যান্য (Other)</option>
                                </select>
                            </div>

                            <!-- Trx / Ref No -->
                            <div class="form-group" style="margin-bottom: 0;">
                                <label class="form-label">Trx / Reference No (Optional)</label>
                                <input 
                                    type="text" 
                                    v-model="paymentForm.reference_no" 
                                    placeholder="e.g. TRX1092837"
                                    class="form-input" 
                                    :disabled="paymentForm.payment_method === 'cash'"
                                    :style="paymentForm.payment_method === 'cash' ? 'opacity: 0.5; cursor: not-allowed; background-color: rgba(15, 23, 42, 0.4);' : ''"
                                />
                            </div>
                        </div>

                        <!-- Notes -->
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="form-label">Payment Notes / Remarks (Optional)</label>
                            <textarea 
                                v-model="paymentForm.notes" 
                                rows="2" 
                                class="form-input" 
                                placeholder="Enter payment details, receipt info, etc..."
                            ></textarea>
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" @click="closePaymentModal">Cancel</button>
                        <button type="submit" class="btn btn-primary" :disabled="paymentForm.processing">
                            {{ paymentForm.processing ? 'Saving...' : 'Submit Payment Record' }}
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { ref, watch, onMounted } from 'vue';
import { Link, router, useForm } from '@inertiajs/vue3';
import axios from 'axios';
import AppLayout from '../Layouts/AppLayout.vue';
import SearchableSelect from '../Components/SearchableSelect.vue';

const props = defineProps({
    reports: {
        type: Object,
        required: true
    },
    categories: {
        type: Array,
        required: true
    },
    selectedMonth: {
        type: String,
        required: true
    },
    summary: {
        type: Object,
        required: true
    },
    filters: {
        type: Object,
        default: () => ({})
    }
});

// Location list refs
const districts = ref([]);
const thanas = ref([]);
const areas = ref([]);

// Get previous YYYY-MM
const getPreviousMonth = () => {
    const d = new Date();
    d.setDate(1);
    d.setMonth(d.getMonth() - 1);
    const year = d.getFullYear();
    const month = String(d.getMonth() + 1).padStart(2, '0');
    return `${year}-${month}`;
};

// Filter local model references
const filters = ref({
    search: props.filters.search || '',
    category_id: props.filters.category_id || null,
    district_id: props.filters.district_id || null,
    thana_id: props.filters.thana_id || null,
    area_id: props.filters.area_id || null,
    month_year: props.filters.month_year || props.selectedMonth || getPreviousMonth(),
    payment_status: props.filters.payment_status || null,
});

const expandedHistory = ref({});

const toggleHistory = (id) => {
    expandedHistory.value[id] = !expandedHistory.value[id];
};

// Payment Modal State & Form
const activePaymentCustomer = ref(null);

const getTodayDate = () => {
    const today = new Date();
    const offset = today.getTimezoneOffset();
    const localDate = new Date(today.getTime() - (offset * 60 * 1000));
    return localDate.toISOString().split('T')[0];
};

const paymentForm = useForm({
    daily_report_id: '',
    month_year: props.selectedMonth || getPreviousMonth(),
    payment_date: getTodayDate(),
    amount: '',
    payment_status: 'paid',
    payment_method: 'cash',
    reference_no: '',
    notes: ''
});

// Watch payment method: reset reference_no if cash selected
watch(() => paymentForm.payment_method, (newVal) => {
    if (newVal === 'cash') {
        paymentForm.reference_no = '';
    }
});

const getMonthPayment = (report, monthYear) => {
    if (!report.monthly_payments || report.monthly_payments.length === 0) return null;
    return report.monthly_payments.find(p => p.month_year === monthYear) || null;
};

const openPaymentModal = (report) => {
    activePaymentCustomer.value = report;
    const existing = getMonthPayment(report, filters.value.month_year);

    paymentForm.daily_report_id = report.id;
    paymentForm.month_year = filters.value.month_year;
    paymentForm.payment_date = existing ? (existing.payment_date ? existing.payment_date.split('T')[0] : getTodayDate()) : getTodayDate();
    paymentForm.amount = existing ? existing.amount : '';
    paymentForm.payment_status = 'paid';
    paymentForm.payment_method = existing ? existing.payment_method : 'cash';
    paymentForm.reference_no = existing ? (existing.reference_no || '') : '';
    paymentForm.notes = existing ? (existing.notes || '') : '';
};

const closePaymentModal = () => {
    activePaymentCustomer.value = null;
    paymentForm.reset();
};

const submitPayment = () => {
    paymentForm.post('/monthly-payments', {
        onSuccess: () => {
            closePaymentModal();
        }
    });
};

const deletePayment = (paymentId) => {
    if (confirm('Are you sure you want to delete this payment record?')) {
        router.delete(`/monthly-payments/${paymentId}`, {
            preserveScroll: true
        });
    }
};

// Location cascading watchers
watch(() => filters.value.district_id, async (newVal) => {
    filters.value.thana_id = null;
    filters.value.area_id = null;
    thanas.value = [];
    areas.value = [];
    if (newVal) {
        const response = await axios.get(`/api/districts/${newVal}/thanas`);
        thanas.value = response.data;
    }
    handleFilterChange();
});

watch(() => filters.value.thana_id, async (newVal) => {
    filters.value.area_id = null;
    areas.value = [];
    if (newVal) {
        const response = await axios.get(`/api/thanas/${newVal}/areas`);
        areas.value = response.data;
    }
    handleFilterChange();
});

onMounted(async () => {
    // 1. Fetch all districts
    const distRes = await axios.get('/api/districts');
    districts.value = distRes.data;

    // 2. Fetch Thanas if district is set
    if (filters.value.district_id) {
        const thanaRes = await axios.get(`/api/districts/${filters.value.district_id}/thanas`);
        thanas.value = thanaRes.data;
    }

    // 3. Fetch Areas if thana is set
    if (filters.value.thana_id) {
        const areaRes = await axios.get(`/api/thanas/${filters.value.thana_id}/areas`);
        areas.value = areaRes.data;
    }
});

let timeout = null;
const handleFilterChange = () => {
    clearTimeout(timeout);
    timeout = setTimeout(() => {
        router.get('/monthly-payments', filters.value, {
            preserveState: true,
            preserveScroll: true,
            replace: true
        });
    }, 300);
};

const resetFilters = () => {
    filters.value = {
        search: '',
        category_id: null,
        district_id: null,
        thana_id: null,
        area_id: null,
        month_year: getPreviousMonth(),
        payment_status: null
    };
    thanas.value = [];
    areas.value = [];
    router.get('/monthly-payments', {});
};

const formatMoney = (val) => {
    if (val === null || val === undefined) return '0.00';
    return Number(val).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
};

const formatDate = (dateString) => {
    if (!dateString) return '';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', {
        month: 'short',
        day: 'numeric',
        year: 'numeric'
    });
};
</script>

<style scoped>
.payment-badge {
    display: inline-block;
    padding: 3px 10px;
    border-radius: 12px;
    font-size: 0.72rem;
    font-weight: 700;
}

.payment-badge.paid {
    background: rgba(34, 197, 94, 0.2);
    color: #4ade80;
    border: 1px solid rgba(34, 197, 94, 0.4);
}

.payment-badge.pending {
    background: rgba(239, 68, 68, 0.2);
    color: #f87171;
    border: 1px solid rgba(239, 68, 68, 0.4);
}

.payment-badge.partial {
    background: rgba(234, 179, 8, 0.2);
    color: #facc15;
    border: 1px solid rgba(234, 179, 8, 0.4);
}

/* Responsive Modal Styling */
.modal-backdrop {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(15, 23, 42, 0.85);
    backdrop-filter: blur(4px);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 99999;
    padding: 16px;
}

.modal-card {
    background: var(--bg-card, #1e293b);
    border: 1px solid var(--border-color, #334155);
    border-radius: 14px;
    width: 100%;
    max-width: 540px;
    max-height: 90vh;
    display: flex;
    flex-direction: column;
    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.75);
    overflow: hidden;
}

.modal-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    padding: 16px 20px;
    border-bottom: 1px solid var(--border-color, #334155);
    background: rgba(15, 23, 42, 0.3);
}

.modal-title {
    margin: 0;
    font-size: 1.1rem;
    font-weight: 600;
    color: var(--text-main, #f8fafc);
}

.btn-close {
    background: none;
    border: none;
    font-size: 24px;
    color: var(--text-secondary, #94a3b8);
    cursor: pointer;
    line-height: 1;
    padding: 0 4px;
}

.modal-body {
    padding: 20px;
    overflow-y: auto;
    max-height: calc(90vh - 130px);
}

.modal-info-box {
    background: rgba(15, 23, 42, 0.6);
    border: 1px solid var(--border-color, #334155);
    border-radius: 8px;
    padding: 12px;
    margin-bottom: 16px;
    font-size: 0.83rem;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 8px;
}

.modal-form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14px;
    margin-bottom: 14px;
}

.modal-footer {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
    padding: 14px 20px;
    border-top: 1px solid var(--border-color, #334155);
    background: rgba(15, 23, 42, 0.3);
}

/* Device Breakpoints Responsiveness */
@media (max-width: 768px) {
    .metrics-grid {
        grid-template-columns: repeat(2, 1fr) !important;
        gap: 10px !important;
    }

    .filter-toolbar {
        display: grid !important;
        grid-template-columns: repeat(2, 1fr);
        gap: 10px;
    }

    .filter-item {
        min-width: 0 !important;
        width: 100%;
    }

    .filter-toolbar .btn-secondary {
        grid-column: span 2;
        width: 100%;
    }
}

@media (max-width: 576px) {
    .metrics-grid {
        grid-template-columns: 1fr !important;
    }

    .filter-toolbar {
        grid-template-columns: 1fr;
    }

    .filter-toolbar .btn-secondary {
        grid-column: span 1;
    }

    .modal-info-box {
        grid-template-columns: 1fr;
    }

    .modal-form-row {
        grid-template-columns: 1fr;
        gap: 10px;
    }

    .modal-body {
        padding: 14px;
    }

    .modal-footer {
        flex-direction: column-reverse;
    }

    .modal-footer .btn {
        width: 100%;
    }
}
</style>
