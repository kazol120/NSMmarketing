<template>
    <AppLayout title="Daily Reports Log" subtitle="Search and filter daily marketing activity reports">
        <template #header-actions>
            <Link href="/reports/create" class="btn btn-primary">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 4px;"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                New Daily Report
            </Link>
        </template>

        <!-- Filter Toolbar -->
        <section class="filter-toolbar">
            <div class="filter-item">
                <label class="form-label">Search keywords</label>
                <input 
                    type="text" 
                    v-model="filters.search" 
                    @input="handleFilterChange"
                    placeholder="Customer, phone, store, area, thana..." 
                    class="form-input"
                />
            </div>

            <div class="filter-item">
                <label class="form-label">Project Type</label>
                <select v-model="filters.category_id" @change="handleFilterChange" class="form-select">
                    <option :value="null">All Project Categories</option>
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

            <button @click="resetFilters" class="btn btn-secondary" style="height: 46px;">
                Reset
            </button>
        </section>

        <!-- Reports Log Panel -->
        <div class="panel">
            <div class="table-container" v-if="reports.data.length > 0">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th style="width: 45px; text-align: center;">SL</th>
                            <th>Date</th>
                            <th>Customer & Store details</th>
                            <th>Designation</th>
                            <th>Project Category</th>
                            <th>Submitted By</th>
                            <th>Signal Status</th>
                            <th>Notes</th>
                        </tr>
                    </thead>
                    <tbody>
                        <template v-for="(report, index) in reports.data" :key="report.id">
                            <tr>
                                <td style="font-weight: 700; color: var(--text-secondary); text-align: center;">
                                    {{ ((reports.current_page - 1) * reports.per_page) + index + 1 }}
                                </td>
                                <td style="font-weight: 600; white-space: nowrap;">
                                    {{ formatDate(report.report_date) }}
                                </td>
                                <td>
                                    <div style="font-weight: 700; color: var(--text-primary);">
                                        {{ report.customer_name }}
                                    </div>
                                    <div style="font-size: 0.82rem; color: var(--text-secondary);">
                                        {{ report.phone_number }}
                                    </div>
                                    <div style="font-size: 0.82rem; color: var(--color-accent); font-weight: 500; margin-top: 4px;">
                                        {{ report.store_or_organization_name }}
                                        <span v-if="report.address" style="color: var(--text-secondary); display: block; font-size: 0.78rem; font-weight: 400; margin-top: 2px;">
                                            🏠 <span v-if="report.ward_no">Ward {{ report.ward_no }}, </span>{{ report.address }}
                                        </span>
                                        <span v-if="report.area" style="color: var(--text-secondary); font-size: 0.78rem; display: block; margin-top: 2px; font-weight: 400;">
                                            📍 {{ report.area.name }} ({{ report.area.thana?.name }}, {{ report.area.thana?.district?.name }})
                                        </span>
                                    </div>
                                </td>
                                <td>{{ report.customer_designation?.name || 'N/A' }}</td>
                                <td>
                                    <span class="badge badge-secondary">{{ report.category?.name || 'Deleted Category' }}</span>
                                </td>
                                <td style="font-weight: 500;">{{ report.user?.name || 'Unknown Officer' }}</td>
                                 <td style="position: relative;">
                                     <div style="cursor: pointer; display: inline-flex; align-items: center;" @click.stop="toggleSignalSelector(report.id)">
                                         <span :class="['status-signal', report.signal]" style="display: inline-flex; align-items: center; gap: 6px; padding-right: 8px;">
                                             {{ report.signal }}
                                             <svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" style="opacity: 0.7;"><polyline points="6 9 12 15 18 9"></polyline></svg>
                                         </span>
                                     </div>

                                     <!-- Inline Signal Change Dropdown -->
                                     <div 
                                         v-if="activeSignalSelectorId === report.id" 
                                         style="position: absolute; top: 100%; left: 0; background: #1e293b; border: 1px solid var(--border-color); border-radius: var(--radius-sm); padding: 6px; display: flex; flex-direction: column; gap: 6px; z-index: 50; box-shadow: var(--shadow-lg);"
                                         @click.stop
                                     >
                                         <button 
                                             v-for="sig in ['green', 'blue', 'red']" 
                                             :key="sig"
                                             @click="changeReportSignal(report.id, sig)"
                                             :class="['status-signal', sig]"
                                             style="border: none; cursor: pointer; text-align: center; width: 80px; padding: 6px; border-radius: 4px;"
                                         >
                                             {{ sig }}
                                         </button>
                                     </div>
                                 </td>
                                 <td>
                                     <div style="display: flex; gap: 6px; align-items: center; flex-wrap: wrap;">
                                         <button 
                                             v-if="report.notes || (report.status_histories && report.status_histories.length > 0)"
                                             @click="toggleNotes(report.id)" 
                                             class="btn btn-secondary" 
                                             style="padding: 6px 10px; font-size: 0.75rem;"
                                         >
                                             {{ expandedNotes[report.id] ? 'Hide' : 'Details' }}
                                         </button>

                                         <button 
                                             v-if="report.follow_ups && report.follow_ups.length > 0"
                                             @click="toggleFollowup(report.id)" 
                                             class="btn-followup-action"
                                             title="Toggle Followup History"
                                         >
                                             💬 Followup ({{ report.follow_ups.length }})
                                         </button>

                                         <span v-if="(!report.notes && (!report.status_histories || report.status_histories.length === 0)) && (!report.follow_ups || report.follow_ups.length === 0)" style="color: var(--text-muted); font-size: 0.8rem;">-</span>
                                     </div>
                                 </td>
                             </tr>
                             
                             <!-- Expanded Notes & Status History -->
                             <tr v-if="expandedNotes[report.id]">
                                 <td colspan="8" style="background-color: rgba(255, 255, 255, 0.02); padding: 16px 30px;">
                                     <div v-if="report.notes" style="font-size: 0.88rem; color: var(--text-secondary); line-height: 1.6; border-left: 2px solid var(--color-accent); padding-left: 14px; margin-bottom: 16px;">
                                         <strong style="color: var(--text-primary); display: block; margin-bottom: 4px;">Notes & Comments:</strong>
                                         {{ report.notes }}
                                     </div>

                                     <!-- Status Histories Log -->
                                     <div v-if="report.status_histories && report.status_histories.length > 0" style="border-top: 1px solid rgba(255,255,255,0.06); padding-top: 12px;">
                                         <div style="font-weight: 600; margin-bottom: 8px; font-size: 0.82rem; display: flex; align-items: center; gap: 4px; color: var(--color-accent);">
                                             <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                                             Status Transitions History ({{ report.status_histories.length }} updates)
                                         </div>
                                         <div style="display: flex; flex-direction: column; gap: 6px; font-size: 0.78rem; max-width: 500px;">
                                             <div 
                                                 v-for="history in report.status_histories" 
                                                 :key="history.id"
                                                 style="display: flex; align-items: center; justify-content: space-between; background: rgba(255,255,255,0.02); padding: 8px 12px; border-radius: 4px; border: 1px solid var(--border-color);"
                                             >
                                                 <div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap;">
                                                     <span style="color: var(--text-secondary); font-weight: 600;">{{ history.user?.name }}:</span>
                                                     <span :class="['status-signal', history.from_signal]" style="padding: 2px 6px; font-size: 0.65rem;">{{ history.from_signal }}</span>
                                                     <span style="color: var(--text-muted);">➔</span>
                                                     <span :class="['status-signal', history.to_signal]" style="padding: 2px 6px; font-size: 0.65rem;">{{ history.to_signal }}</span>
                                                 </div>
                                                 <span style="color: var(--text-muted); font-size: 0.72rem;">{{ formatDate(history.created_at) }}</span>
                                             </div>
                                         </div>
                                     </div>
                                 </td>
                             </tr>

                             <!-- Expanded Followup History Row -->
                             <tr v-if="expandedFollowups[report.id]">
                                 <td colspan="8" style="background-color: rgba(99, 102, 241, 0.04); padding: 18px 30px; border-bottom: 1px solid var(--border-color);">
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
                <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-bottom: 16px; color: var(--text-muted);"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                <h3 style="font-family: var(--font-heading); margin-bottom: 8px;">No Reports Found</h3>
                <p style="font-size: 0.9rem;">
                    Try adjusting your keyword query, filters, category dropdowns, or date ranges.
                </p>
            </div>
        </div>

        <!-- Pagination Controls -->
        <div class="pagination-wrapper" v-if="reports.links.length > 3">
            <div class="pagination-bar">
                <template v-for="(link, key) in reports.links" :key="key">
                    <span v-if="!link.url" class="page-link disabled" v-html="link.label"></span>
                    <Link 
                        v-else 
                        :href="link.url" 
                        :class="['page-link', { active: link.active }]" 
                        v-html="link.label"
                        preserve-scroll
                    />
                </template>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { ref, watch, onMounted, onUnmounted } from 'vue';
import { Link, router } from '@inertiajs/vue3';
import axios from 'axios';
import AppLayout from '../Layouts/AppLayout.vue';
import SearchableSelect from '../Components/SearchableSelect.vue';

const activeSignalSelectorId = ref(null);
const expandedNotes = ref({});
const expandedFollowups = ref({});

const toggleNotes = (id) => {
    expandedNotes.value[id] = !expandedNotes.value[id];
};

const toggleFollowup = (id) => {
    expandedFollowups.value[id] = !expandedFollowups.value[id];
};

const toggleSignalSelector = (reportId) => {
    if (activeSignalSelectorId.value === reportId) {
        activeSignalSelectorId.value = null;
    } else {
        activeSignalSelectorId.value = reportId;
    }
};

const changeReportSignal = (reportId, newSignal) => {
    activeSignalSelectorId.value = null;
    router.patch(`/reports/${reportId}/signal`, { signal: newSignal }, {
        preserveScroll: true,
        preserveState: true,
    });
};

const closeSignalSelector = () => {
    activeSignalSelectorId.value = null;
};

onMounted(() => {
    window.addEventListener('click', closeSignalSelector);
});

onUnmounted(() => {
    window.removeEventListener('click', closeSignalSelector);
});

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

// Location list refs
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

// Watch district changes to fetch child thanas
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

// Watch thana changes to fetch child areas
watch(() => filters.value.thana_id, async (newVal) => {
    filters.value.area_id = null;
    areas.value = [];
    if (newVal) {
        const response = await axios.get(`/api/thanas/${newVal}/areas`);
        areas.value = response.data;
    }
    handleFilterChange();
});

// Load location options on mount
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

// Debounce search trigger
let timeout = null;
const handleFilterChange = () => {
    clearTimeout(timeout);
    timeout = setTimeout(() => {
        router.get('/reports', filters.value, {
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
    router.get('/reports', {});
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
