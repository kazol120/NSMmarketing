<template>
    <AppLayout title="Customer Reports" subtitle="Analyze, filter, and export customer marketing records">
        <template #header-actions>
            <div style="display: flex; gap: 12px;">
                <!-- Download PDF Button -->
                <a 
                    :href="getExportUrl('/customer-reports/print')" 
                    target="_blank" 
                    class="btn btn-secondary" 
                    style="display: inline-flex; align-items: center; gap: 6px; padding: 10px 16px;"
                >
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                    Download PDF
                </a>

                <!-- Export Excel Button -->
                <a 
                    :href="getExportUrl('/customer-reports/export-csv')" 
                    class="btn btn-primary"
                    style="display: inline-flex; align-items: center; gap: 6px; padding: 10px 16px;"
                >
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path><polyline points="7 10 12 15 17 10"></polyline><line x1="12" y1="15" x2="12" y2="3"></line></svg>
                    Export Excel (XLSX)
                </a>
            </div>
        </template>

        <!-- Filter Toolbar -->
        <section class="filter-toolbar" style="margin-bottom: 24px;">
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

            <div class="filter-item">
                <label class="form-label">Signal Light</label>
                <select v-model="filters.signal" @change="handleFilterChange" class="form-select">
                    <option :value="null">All Signals</option>
                    <option value="green">Green (Excellent)</option>
                    <option value="blue">Blue (Stable)</option>
                    <option value="red">Red (Critical)</option>
                </select>
            </div>

            <div class="filter-item">
                <label class="form-label">Date From</label>
                <input 
                    type="date" 
                    v-model="filters.date_from" 
                    @change="handleFilterChange" 
                    class="form-input"
                />
            </div>

            <div class="filter-item">
                <label class="form-label">Date To</label>
                <input 
                    type="date" 
                    v-model="filters.date_to" 
                    @change="handleFilterChange" 
                    class="form-input"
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
                            <th style="width: 100px;">Date</th>
                            <th>Customer details</th>
                            <th>Phone Number</th>
                            <th>Project Type</th>
                            <th>Full Address</th>
                            <th style="width: 110px; text-align: center;">Status</th>
                            <th style="width: 130px; text-align: center;">Followup</th>
                        </tr>
                    </thead>
                    <tbody>
                        <template v-for="report in reports.data" :key="report.id">
                            <tr>
                                <td style="font-weight: 500; white-space: nowrap;">
                                    {{ formatDate(report.report_date) }}
                                </td>
                                <td>
                                    <div style="font-weight: 600; font-size: 0.95rem;">
                                        {{ report.customer_name }}
                                        <span v-if="report.customer_designation" style="font-size: 0.78rem; font-weight: 400; color: var(--text-muted);">
                                            ({{ report.customer_designation.name }})
                                        </span>
                                    </div>
                                    <div style="font-size: 0.8rem; color: var(--text-secondary); margin-top: 2px;">
                                        🏢 {{ report.store_or_organization_name }}
                                    </div>
                                </td>
                                <td style="font-weight: 600; color: var(--color-accent);">
                                    {{ report.phone_number }}
                                </td>
                                <td>
                                    <span class="badge badge-secondary">{{ report.category?.name || 'Deleted Category' }}</span>
                                </td>
                                <td>
                                    <div style="font-size: 0.88rem; color: var(--text-primary);">
                                        <span v-if="report.ward_no" style="font-weight: 700; color: var(--color-indigo-light, #818cf8);">
                                            Ward {{ report.ward_no }},
                                        </span>
                                        {{ report.address }}
                                    </div>
                                    <div style="font-size: 0.75rem; color: var(--text-muted); margin-top: 3px;">
                                        📍 {{ report.area?.name || 'N/A' }} ➔ {{ report.area?.thana?.name || 'N/A' }} ({{ report.area?.thana?.district?.name || 'N/A' }})
                                    </div>
                                </td>
                                <td style="text-align: center;">
                                    <span :class="['status-signal', report.signal]">{{ report.signal }}</span>
                                </td>
                                <td style="text-align: center;">
                                    <button 
                                        v-if="report.follow_ups && report.follow_ups.length > 0"
                                        @click="toggleFollowup(report.id)" 
                                        class="btn-followup-action"
                                        title="Toggle Followup History"
                                    >
                                        💬 Followup ({{ report.follow_ups.length }})
                                    </button>
                                    <span v-else style="color: var(--text-muted); font-size: 0.8rem;">-</span>
                                </td>
                            </tr>

                            <!-- Expanded Followup History Row -->
                            <tr v-if="expandedFollowups[report.id]">
                                <td colspan="7" style="background-color: rgba(99, 102, 241, 0.04); padding: 18px 30px; border-bottom: 1px solid var(--border-color);">
                                    <div style="font-weight: 600; font-size: 0.88rem; color: var(--color-indigo, #6366f1); margin-bottom: 12px; display: flex; align-items: center; gap: 6px;">
                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg>
                                        Followup History Details for {{ report.customer_name }} ({{ report.phone_number }})
                                    </div>

                                    <div v-if="report.follow_ups && report.follow_ups.length > 0" style="display: flex; flex-direction: column; gap: 10px; max-width: 850px;">
                                        <div 
                                            v-for="fp in report.follow_ups" 
                                            :key="fp.id"
                                            style="background: rgba(15, 23, 42, 0.7); border: 1px solid var(--border-color); border-radius: 8px; padding: 12px 16px;"
                                        >
                                            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; flex-wrap: wrap; gap: 8px;">
                                                <div style="display: flex; align-items: center; gap: 10px;">
                                                    <span style="font-weight: 600; color: var(--text-primary); font-size: 0.88rem;">
                                                        📅 {{ formatDate(fp.follow_up_date) }}
                                                    </span>
                                                    <span :class="['status-signal', fp.signal || report.signal]" style="padding: 2px 8px; font-size: 0.68rem; text-transform: uppercase;">
                                                        {{ fp.signal || report.signal }}
                                                    </span>
                                                </div>
                                                <span style="font-size: 0.8rem; color: var(--text-muted);">
                                                    Officer: <strong style="color: var(--text-secondary);">{{ fp.user?.name || 'Officer' }}</strong>
                                                </span>
                                            </div>

                                            <div style="font-size: 0.88rem; color: var(--text-secondary); white-space: pre-line; line-height: 1.5; background: rgba(0, 0, 0, 0.25); padding: 10px 12px; border-radius: 6px; border-left: 3px solid var(--color-indigo, #6366f1);">
                                                {{ fp.remarks }}
                                            </div>

                                            <div v-if="fp.next_follow_up_date" style="margin-top: 6px; font-size: 0.78rem; color: var(--color-indigo, #6366f1); font-weight: 500;">
                                                🎯 Next Follow Up Date: {{ formatDate(fp.next_follow_up_date) }}
                                            </div>
                                        </div>
                                    </div>

                                    <div v-else style="color: var(--text-muted); font-size: 0.85rem; font-style: italic;">
                                        No follow-up entries submitted for this customer yet.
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
                <p style="font-size: 0.95rem; font-weight: 600;">No customer records match your filter criteria.</p>
                <p style="font-size: 0.82rem; color: var(--text-muted); margin-top: 4px;">Adjust filters or click Reset to clear constraints.</p>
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
    </AppLayout>
</template>

<script setup>
import { ref, watch, onMounted } from 'vue';
import { Link, router } from '@inertiajs/vue3';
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
    filters: {
        type: Object,
        default: () => ({})
    }
});

// Cascading select options
const districts = ref([]);
const thanas = ref([]);
const areas = ref([]);

// Filter local model references
const filters = ref({
    search: props.filters.search || '',
    category_id: props.filters.category_id || null,
    district_id: props.filters.district_id || null,
    thana_id: props.filters.thana_id || null,
    area_id: props.filters.area_id || null,
    signal: props.filters.signal || null,
    date_from: props.filters.date_from || '',
    date_to: props.filters.date_to || ''
});

// Watchers for cascading location fetches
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

    // 2. Fetch Thanas if district is set in loaded page filters
    if (filters.value.district_id) {
        const thanaRes = await axios.get(`/api/districts/${filters.value.district_id}/thanas`);
        thanas.value = thanaRes.data;
    }

    // 3. Fetch Areas if thana is set in loaded page filters
    if (filters.value.thana_id) {
        const areaRes = await axios.get(`/api/thanas/${filters.value.thana_id}/areas`);
        areas.value = areaRes.data;
    }
});

// Debounce search trigger
let timeout = null;
const handleFilterChange = () => {
    clearTimeout(timeout);
    timeout = setTimeout(() => {
        router.get('/customer-reports', filters.value, {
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
        signal: null,
        date_from: '',
        date_to: ''
    };
    thanas.value = [];
    areas.value = [];
    router.get('/customer-reports', {});
};

// Generate export links with active filter query parameters
const getExportUrl = (baseUrl) => {
    const params = new URLSearchParams();
    Object.keys(filters.value).forEach(key => {
        if (filters.value[key] !== null && filters.value[key] !== '') {
            params.append(key, filters.value[key]);
        }
    });
    return `${baseUrl}?${params.toString()}`;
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

const expandedFollowups = ref({});
const toggleFollowup = (id) => {
    expandedFollowups.value[id] = !expandedFollowups.value[id];
};
</script>

<style scoped>
.btn-followup-action {
    display: inline-flex;
    align-items: center;
    gap: 4px;
    padding: 5px 10px;
    font-size: 0.75rem;
    font-weight: 600;
    color: #ffffff !important;
    background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%) !important;
    border: none !important;
    border-radius: 6px !important;
    cursor: pointer;
    transition: all 0.2s ease;
    box-shadow: 0 2px 6px rgba(99, 102, 241, 0.35);
}

.btn-followup-action:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 10px rgba(99, 102, 241, 0.5);
    background: linear-gradient(135deg, #4f46e5 0%, #4338ca 100%) !important;
}
</style>
