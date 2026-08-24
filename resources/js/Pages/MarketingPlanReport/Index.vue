<template>
    <AppLayout title="Marketing Plan Report">
        <!-- Page Header -->
        <div class="page-header" style="margin-bottom: 24px; display: flex; justify-content: space-between; align-items: flex-start; flex-wrap: wrap; gap: 16px;">
            <div>
                <h1 style="font-size: 1.6rem; font-weight: 700; font-family: var(--font-heading); color: var(--text-primary); margin: 0 0 6px 0;">
                    📈 Marketing Plan Analytics & Report
                </h1>
                <p style="color: var(--text-secondary); font-size: 0.9rem; margin: 0;">
                    Product-wise target frequency and percentage breakdown based on daily marketing plans.
                </p>
            </div>
        </div>

        <!-- Filter Panel -->
        <div class="card" style="margin-bottom: 24px; padding: 20px;">
            <div style="display: flex; flex-wrap: wrap; gap: 16px; align-items: flex-end;">
                <!-- Officer Filter (Admin/Manager Only) -->
                <div v-if="officers && officers.length > 0" style="flex: 1; min-width: 200px;">
                    <label class="form-label" style="margin-bottom: 6px; display: block; font-size: 0.82rem;">Filter by Marketing Officer</label>
                    <select v-model="filterOfficerId" class="form-input" style="width: 100%;">
                        <option :value="null">-- All Marketing Officers --</option>
                        <option v-for="officer in officers" :key="officer.id" :value="officer.id">
                            👤 {{ officer.name }}
                        </option>
                    </select>
                </div>

                <!-- Date Range -->
                <div style="flex: 1; min-width: 160px;">
                    <label class="form-label" style="margin-bottom: 6px; display: block; font-size: 0.82rem;">Date From</label>
                    <input type="date" v-model="filterDateFrom" class="form-input" style="width: 100%;" />
                </div>

                <div style="flex: 1; min-width: 160px;">
                    <label class="form-label" style="margin-bottom: 6px; display: block; font-size: 0.82rem;">Date To</label>
                    <input type="date" v-model="filterDateTo" class="form-input" style="width: 100%;" />
                </div>

                <!-- Quick Date Presets -->
                <div style="display: flex; gap: 8px;">
                    <button type="button" @click="setThisMonth" class="btn btn-secondary" style="padding: 8px 12px; font-size: 0.8rem;">
                        📅 This Month
                    </button>
                    <button type="button" @click="applyFilters" class="btn btn-primary" style="padding: 8px 18px; font-size: 0.85rem;">
                        🔍 Filter
                    </button>
                    <button type="button" @click="resetFilters" class="btn btn-secondary" style="padding: 8px 14px; font-size: 0.85rem;">
                        🔄 Reset
                    </button>
                </div>
            </div>
        </div>

        <!-- Summary Stat Cards -->
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 18px; margin-bottom: 28px;">
            <!-- Total Days -->
            <div class="card" style="padding: 20px; border-left: 4px solid var(--color-indigo, #6366f1); background: linear-gradient(135deg, rgba(99, 102, 241, 0.08) 0%, rgba(15, 23, 42, 0.6) 100%);">
                <div style="font-size: 0.82rem; text-transform: uppercase; letter-spacing: 0.5px; color: var(--text-secondary); font-weight: 600; margin-bottom: 6px;">
                    Total Marketing Days
                </div>
                <div style="font-size: 1.8rem; font-weight: 800; color: var(--text-primary); font-family: var(--font-heading);">
                    {{ summary.total_plans }} <span style="font-size: 0.9rem; font-weight: 500; color: var(--text-muted);">Days</span>
                </div>
            </div>

            <!-- Field Marketing Days -->
            <div class="card" style="padding: 20px; border-left: 4px solid #10b981; background: linear-gradient(135deg, rgba(16, 185, 129, 0.08) 0%, rgba(15, 23, 42, 0.6) 100%);">
                <div style="font-size: 0.82rem; text-transform: uppercase; letter-spacing: 0.5px; color: var(--text-secondary); font-weight: 600; margin-bottom: 6px;">
                    🌐 Field Marketing Days
                </div>
                <div style="font-size: 1.8rem; font-weight: 800; color: #34d399; font-family: var(--font-heading);">
                    {{ summary.field_marketing_plans }} 
                    <span style="font-size: 0.85rem; font-weight: 600; color: #10b981; margin-left: 4px;">
                        ({{ summary.total_plans > 0 ? roundPerc((summary.field_marketing_plans / summary.total_plans) * 100) : 0 }}%)
                    </span>
                </div>
            </div>

            <!-- Official Work Days -->
            <div class="card" style="padding: 20px; border-left: 4px solid #f59e0b; background: linear-gradient(135deg, rgba(245, 158, 11, 0.08) 0%, rgba(15, 23, 42, 0.6) 100%);">
                <div style="font-size: 0.82rem; text-transform: uppercase; letter-spacing: 0.5px; color: var(--text-secondary); font-weight: 600; margin-bottom: 6px; display: flex; justify-content: space-between; align-items: center;">
                    <span>🏢 Official Work Days</span>
                    <button 
                        v-if="summary.official_work_plans > 0"
                        type="button" 
                        @click="openOfficialWorkModal" 
                        style="font-size: 0.72rem; padding: 2px 8px; background: rgba(245, 158, 11, 0.2); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.4); border-radius: 12px; cursor: pointer; font-weight: 600; display: inline-flex; align-items: center; gap: 4px;"
                    >
                        <span>👁️ Details</span>
                    </button>
                </div>
                <div style="font-size: 1.8rem; font-weight: 800; color: #fbbf24; font-family: var(--font-heading);">
                    {{ summary.official_work_plans }}
                    <span style="font-size: 0.85rem; font-weight: 600; color: #f59e0b; margin-left: 4px;">
                        ({{ summary.total_plans > 0 ? roundPerc((summary.official_work_plans / summary.total_plans) * 100) : 0 }}%)
                    </span>
                </div>
            </div>

            <!-- Targeted Ready Products -->
            <div class="card" style="padding: 20px; border-left: 4px solid #8b5cf6; background: linear-gradient(135deg, rgba(139, 92, 246, 0.08) 0%, rgba(15, 23, 42, 0.6) 100%);">
                <div style="font-size: 0.82rem; text-transform: uppercase; letter-spacing: 0.5px; color: var(--text-secondary); font-weight: 600; margin-bottom: 6px;">
                    📦 Targeted Products
                </div>
                <div style="font-size: 1.8rem; font-weight: 800; color: #a78bfa; font-family: var(--font-heading);">
                    {{ summary.targeted_products_count }} <span style="font-size: 0.9rem; font-weight: 500; color: var(--text-muted);">Products</span>
                </div>
            </div>
        </div>

        <!-- Product-wise Marketing Percentage Table -->
        <div class="card" style="padding: 0; overflow: hidden;">
            <div style="padding: 16px 20px; background: rgba(255, 255, 255, 0.02); border-bottom: 1px solid var(--border-color); display: flex; justify-content: space-between; align-items: center;">
                <h3 style="font-size: 1.05rem; font-weight: 700; font-family: var(--font-heading); color: var(--text-primary); margin: 0;">
                    📊 Product-wise Marketing Frequency & Target %
                </h3>
                <span style="font-size: 0.8rem; color: var(--text-secondary);">
                    Base: <strong>{{ summary.total_plans }} Total Marketing Days</strong>
                </span>
            </div>

            <div v-if="productReport && productReport.length > 0" class="table-responsive" style="overflow-x: auto; width: 100%; -webkit-overflow-scrolling: touch;">
                <table class="data-table" style="min-width: 720px;">
                    <thead>
                        <tr>
                            <th style="width: 60px; text-align: center;">SL</th>
                            <th>Ready Product Name</th>
                            <th style="width: 150px; text-align: center;">Target Count</th>
                            <th style="width: 140px; text-align: center;">Target %</th>
                            <th style="width: 250px;">Visual Percentage Bar</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr v-for="(item, index) in productReport" :key="item.id">
                            <td style="text-align: center; font-weight: 600; color: var(--text-muted);">
                                {{ index + 1 }}
                            </td>
                            <td style="font-weight: 700; color: var(--text-primary);">
                                📦 {{ item.name }}
                            </td>
                            <td style="text-align: center;">
                                <button 
                                    type="button" 
                                    @click="openDetailsModal(item)"
                                    :title="item.target_count > 0 ? 'Click to view marketing goals & notes details' : 'No plans for this product'"
                                    :disabled="item.target_count === 0"
                                    style="font-size: 0.85rem; padding: 6px 16px; background-color: rgba(99, 102, 241, 0.18); color: #818cf8; border: 1px solid rgba(99, 102, 241, 0.4); font-weight: 700; border-radius: 20px; cursor: pointer; transition: all 0.2s; display: inline-flex; align-items: center; justify-content: center; gap: 6px; white-space: nowrap;"
                                >
                                    <span>{{ item.target_count }} {{ item.target_count === 1 ? 'Time' : 'Times' }}</span>
                                    <span v-if="item.target_count > 0" style="font-size: 0.8rem; opacity: 0.9;">👁️ Details</span>
                                </button>
                            </td>
                            <td style="text-align: center; font-weight: 800; font-size: 0.95rem; color: var(--color-indigo, #6366f1);">
                                {{ item.percentage }}%
                            </td>
                            <td>
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <div style="flex-grow: 1; height: 10px; background: rgba(255, 255, 255, 0.06); border-radius: 20px; overflow: hidden; border: 1px solid rgba(255, 255, 255, 0.08);">
                                        <div 
                                            :style="{ 
                                                width: `${Math.min(item.percentage, 100)}%`,
                                                background: item.percentage > 50 ? 'linear-gradient(90deg, #6366f1, #a855f7)' : 'linear-gradient(90deg, #3b82f6, #6366f1)'
                                            }" 
                                            style="height: 100%; border-radius: 20px; transition: width 0.6s ease-in-out;"
                                        ></div>
                                    </div>
                                    <span style="font-size: 0.78rem; font-weight: 600; color: var(--text-secondary); min-width: 40px; text-align: right;">
                                        {{ item.percentage }}%
                                    </span>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <!-- Empty State -->
            <div v-else style="text-align: center; padding: 60px 20px; color: var(--text-secondary);">
                <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="margin-bottom: 12px; opacity: 0.5;">
                    <line x1="18" y1="20" x2="18" y2="10"></line>
                    <line x1="12" y1="20" x2="12" y2="4"></line>
                    <line x1="6" y1="20" x2="6" y2="14"></line>
                </svg>
                <h4 style="font-size: 1.1rem; font-weight: 600; color: var(--text-primary); margin-bottom: 6px;">No Marketing Data Found</h4>
                <p style="font-size: 0.88rem;">No daily marketing plans recorded within the selected date range or filter.</p>
            </div>
        </div>

        <!-- Product Target History Details Modal -->
        <div v-if="showDetailsModal" class="modal-backdrop" @click.self="closeDetailsModal">
            <div class="modal-card" style="max-width: 750px; width: 95%;">
                <div class="modal-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 14px;">
                    <div>
                        <h3 class="modal-title" style="display: flex; align-items: center; gap: 8px; font-size: 1.2rem;">
                            📦 <span>{{ selectedProduct?.name }}</span>
                        </h3>
                        <p style="font-size: 0.82rem; color: var(--text-secondary); margin: 4px 0 0 0;">
                            Marketing goals & notes history (Targeted <strong>{{ selectedProduct?.target_count }}</strong> times in selected period)
                        </p>
                    </div>
                    <button @click="closeDetailsModal" class="modal-close-btn" title="Close Modal">&times;</button>
                </div>

                <div class="modal-body" style="padding: 20px 0; max-height: 450px; overflow-y: auto;">
                    <div v-if="selectedProduct?.plans && selectedProduct.plans.length > 0" class="table-responsive" style="overflow-x: auto; width: 100%; -webkit-overflow-scrolling: touch;">
                        <table class="data-table" style="min-width: 680px; font-size: 0.88rem;">
                            <thead>
                                <tr>
                                    <th style="width: 50px; text-align: center;">SL</th>
                                    <th style="width: 170px;">Target Product</th>
                                    <th>Target Institution / Notes / Goals</th>
                                    <th style="width: 140px;">Date & Time</th>
                                    <th style="width: 140px;">Marketing Officer</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(plan, idx) in selectedProduct.plans" :key="plan.id">
                                    <td style="text-align: center; font-weight: 700; color: var(--color-indigo, #818cf8);">
                                        {{ idx + 1 }}
                                    </td>
                                    <td>
                                        <span class="badge badge-indigo" style="font-size: 0.78rem; padding: 4px 10px; background-color: rgba(99, 102, 241, 0.15); color: #818cf8; border: 1px solid rgba(99, 102, 241, 0.3); font-weight: 700;">
                                            📦 {{ plan.product_name || selectedProduct?.name }}
                                        </span>
                                    </td>
                                    <td style="color: var(--text-primary); font-weight: 600; white-space: pre-line; line-height: 1.5; background: rgba(0, 0, 0, 0.25); padding: 10px 12px; border-radius: 6px; border-left: 3px solid var(--color-indigo, #6366f1);">
                                        {{ plan.notes }}
                                    </td>
                                    <td style="font-weight: 700; color: var(--color-indigo, #6366f1); white-space: nowrap;">
                                        <div>📅 {{ formatDate(plan.plan_date) }}</div>
                                        <div style="font-size: 0.75rem; color: var(--text-muted); font-weight: 400; margin-top: 2px;">
                                            ⏰ {{ formatTimeOnly(plan.created_at) }}
                                        </div>
                                    </td>
                                    <td style="font-weight: 600; color: var(--text-secondary);">
                                        👤 {{ plan.officer_name }}
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div v-else style="text-align: center; padding: 30px; color: var(--text-muted);">
                        No details recorded for this product.
                    </div>
                </div>

                <div class="modal-footer" style="border-top: 1px solid var(--border-color); padding-top: 14px; justify-content: flex-end;">
                    <button type="button" @click="closeDetailsModal" class="btn btn-secondary">Close</button>
                </div>
            </div>
        </div>

        <!-- Official Work Activity History Modal -->
        <div v-if="showOfficialWorkModal" class="modal-backdrop" @click.self="closeOfficialWorkModal">
            <div class="modal-card" style="max-width: 750px; width: 95%;">
                <div class="modal-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 14px;">
                    <div>
                        <h3 class="modal-title" style="display: flex; align-items: center; gap: 8px; font-size: 1.2rem; color: #fbbf24;">
                            🏢 <span>Official Work Activity Log</span>
                        </h3>
                        <p style="font-size: 0.82rem; color: var(--text-secondary); margin: 4px 0 0 0;">
                            Official tasks & work description history (Total <strong>{{ summary.official_work_plans }}</strong> days in selected period)
                        </p>
                    </div>
                    <button @click="closeOfficialWorkModal" class="modal-close-btn" title="Close Modal">&times;</button>
                </div>

                <div class="modal-body" style="padding: 20px 0; max-height: 450px; overflow-y: auto;">
                    <div v-if="officialWorkDetails && officialWorkDetails.length > 0" class="table-responsive" style="overflow-x: auto; width: 100%; -webkit-overflow-scrolling: touch;">
                        <table class="data-table" style="min-width: 680px; font-size: 0.88rem;">
                            <thead>
                                <tr>
                                    <th style="width: 50px; text-align: center;">SL</th>
                                    <th style="width: 150px;">Work Type</th>
                                    <th>Official Work Description / Notes</th>
                                    <th style="width: 140px;">Date & Time</th>
                                    <th style="width: 140px;">Marketing Officer</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(item, idx) in officialWorkDetails" :key="item.id">
                                    <td style="text-align: center; font-weight: 700; color: #fbbf24;">
                                        {{ idx + 1 }}
                                    </td>
                                    <td>
                                        <span class="badge" style="font-size: 0.78rem; padding: 4px 10px; background-color: rgba(245, 158, 11, 0.15); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.3); font-weight: 700;">
                                            🏢 Official Work
                                        </span>
                                    </td>
                                    <td style="color: var(--text-primary); font-weight: 600; white-space: pre-line; line-height: 1.5; background: rgba(0, 0, 0, 0.25); padding: 10px 12px; border-radius: 6px; border-left: 3px solid #f59e0b;">
                                        {{ item.notes }}
                                    </td>
                                    <td style="font-weight: 700; color: #f59e0b; white-space: nowrap;">
                                        <div>📅 {{ formatDate(item.plan_date) }}</div>
                                        <div style="font-size: 0.75rem; color: var(--text-muted); font-weight: 400; margin-top: 2px;">
                                            ⏰ {{ formatTimeOnly(item.created_at) }}
                                        </div>
                                    </td>
                                    <td style="font-weight: 600; color: var(--text-secondary);">
                                        👤 {{ item.officer_name }}
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div v-else style="text-align: center; padding: 30px; color: var(--text-muted);">
                        No official work recorded in this period.
                    </div>
                </div>

                <div class="modal-footer" style="border-top: 1px solid var(--border-color); padding-top: 14px; justify-content: flex-end;">
                    <button type="button" @click="closeOfficialWorkModal" class="btn btn-secondary">Close</button>
                </div>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { ref } from 'vue';
import { router } from '@inertiajs/vue3';
import AppLayout from '../Layouts/AppLayout.vue';

const props = defineProps({
    summary: Object,
    productReport: Array,
    officialWorkDetails: Array,
    officers: Array,
    filters: Object,
});

const filterOfficerId = ref(props.filters.user_id || null);
const filterDateFrom = ref(props.filters.date_from || '');
const filterDateTo = ref(props.filters.date_to || '');

// Details Modal State
const showDetailsModal = ref(false);
const selectedProduct = ref(null);

// Official Work Modal State
const showOfficialWorkModal = ref(false);

const openOfficialWorkModal = () => {
    showOfficialWorkModal.value = true;
};

const closeOfficialWorkModal = () => {
    showOfficialWorkModal.value = false;
};

const openDetailsModal = (item) => {
    if (!item.plans || item.plans.length === 0) return;
    selectedProduct.value = item;
    showDetailsModal.value = true;
};

const closeDetailsModal = () => {
    showDetailsModal.value = false;
    selectedProduct.value = null;
};

const roundPerc = (val) => {
    return Math.round((val || 0) * 10) / 10;
};

const formatDate = (dateString) => {
    if (!dateString) return 'N/A';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'short',
        day: 'numeric'
    });
};

const formatTimeOnly = (dateString) => {
    if (!dateString) return '';
    const date = new Date(dateString);
    return date.toLocaleTimeString('en-US', {
        hour: '2-digit',
        minute: '2-digit',
        hour12: true
    });
};

const applyFilters = () => {
    router.get('/marketing-plan-report', {
        user_id: filterOfficerId.value,
        date_from: filterDateFrom.value,
        date_to: filterDateTo.value,
    }, {
        preserveState: true,
        preserveScroll: true
    });
};

const setThisMonth = () => {
    const today = new Date();
    const firstDay = new Date(today.getFullYear(), today.getMonth(), 1);
    const lastDay = new Date(today.getFullYear(), today.getMonth() + 1, 0);

    filterDateFrom.value = firstDay.toISOString().split('T')[0];
    filterDateTo.value = lastDay.toISOString().split('T')[0];
    applyFilters();
};

const resetFilters = () => {
    filterOfficerId.value = null;
    filterDateFrom.value = '';
    filterDateTo.value = '';
    router.get('/marketing-plan-report');
};
</script>
