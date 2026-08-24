<template>
    <AppLayout title="Follow Up Management" subtitle="Record and track customer follow-up discussions">
        <template #header-actions>
            <Link href="/reports" class="btn btn-secondary">
                View Daily Reports
            </Link>
        </template>

        <!-- Top Panel: Add Follow Up Entry -->
        <div class="panel" style="margin-bottom: 24px; position: relative; z-index: 100;">
            <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 14px; margin-bottom: 20px;">
                <h3 class="panel-title" style="display: flex; align-items: center; gap: 8px;">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg>
                    New Follow Up Entry
                </h3>
            </div>

            <!-- 1. Customer Search Input -->
            <div class="search-customer-wrapper" style="margin-bottom: 20px; position: relative; z-index: 1000;">
                <label class="form-label">Search Customer by Name or Phone Number *</label>
                <div style="position: relative;">
                    <input 
                        type="text" 
                        v-model="searchQuery" 
                        @input="handleSearchInput"
                        @focus="searchResults.length > 0 && (showSearchResults = true)"
                        placeholder="Type customer name or phone number..." 
                        class="form-input"
                        style="padding-right: 36px;"
                    />
                    <div v-if="searching" style="position: absolute; right: 12px; top: 12px; font-size: 0.8rem; color: var(--text-muted);">
                        Searching...
                    </div>
                </div>

                <!-- Live Search Results Dropdown -->
                <div v-if="searchResults.length > 0 && showSearchResults" class="search-results-dropdown">
                    <div 
                        v-for="report in searchResults" 
                        :key="report.id" 
                        class="search-result-item"
                        @mousedown.prevent="selectCustomer(report)"
                        @click="selectCustomer(report)"
                    >
                        <div style="font-weight: 600; color: var(--text-primary);">
                            {{ report.customer_name }} 
                            <span style="font-weight: normal; color: var(--text-secondary); margin-left: 8px;">({{ report.phone_number }})</span>
                        </div>
                        <div style="font-size: 0.82rem; color: var(--text-muted); margin-top: 2px;">
                            {{ report.store_or_organization_name }} • {{ report.area?.name || 'N/A' }}, {{ report.area?.thana?.name || '' }}
                        </div>
                    </div>
                </div>
            </div>

            <!-- 2. Selected Customer Info Card & Form -->
            <div v-if="selectedReport" class="selected-customer-card">
                <div class="customer-info-grid">
                    <div>
                        <span class="info-label">Customer Name</span>
                        <strong class="info-value">{{ selectedReport.customer_name }}</strong>
                    </div>
                    <div>
                        <span class="info-label">Phone Number</span>
                        <strong class="info-value">{{ selectedReport.phone_number }}</strong>
                    </div>
                    <div>
                        <span class="info-label">Store / Organization</span>
                        <strong class="info-value">{{ selectedReport.store_or_organization_name }}</strong>
                    </div>
                    <div>
                        <span class="info-label">Location</span>
                        <strong class="info-value">
                            {{ selectedReport.area?.name || 'N/A' }}, {{ selectedReport.area?.thana?.name || '' }}
                        </strong>
                    </div>
                    <div>
                        <span class="info-label">Current Signal</span>
                        <span :class="['signal-badge', selectedReport.signal]">
                            {{ selectedReport.signal ? selectedReport.signal.toUpperCase() : 'N/A' }}
                        </span>
                    </div>
                </div>

                <!-- Follow Up Form Inputs -->
                <form @submit.prevent="submitFollowUp" style="margin-top: 20px;">
                    <div class="form-row-3">
                        <!-- Follow Up Date (Auto Today) -->
                        <div class="form-group" style="margin-bottom: 0;">
                            <label for="follow_up_date" class="form-label">Follow Up Date *</label>
                            <input 
                                type="date" 
                                id="follow_up_date" 
                                v-model="form.follow_up_date" 
                                class="form-input" 
                                required
                            />
                            <div v-if="form.errors.follow_up_date" class="text-error">
                                {{ form.errors.follow_up_date }}
                            </div>
                        </div>

                        <!-- Next Follow Up Date (Optional) -->
                        <div class="form-group" style="margin-bottom: 0;">
                            <label for="next_follow_up_date" class="form-label">Next Follow Up Date (Optional)</label>
                            <input 
                                type="date" 
                                id="next_follow_up_date" 
                                v-model="form.next_follow_up_date" 
                                class="form-input" 
                            />
                            <div v-if="form.errors.next_follow_up_date" class="text-error">
                                {{ form.errors.next_follow_up_date }}
                            </div>
                        </div>

                        <!-- Update Signal (Optional) -->
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="form-label">Update Signal Light</label>
                            <select v-model="form.signal" class="form-select">
                                <option value="green">Green (Excellent)</option>
                                <option value="blue">Blue (Stable)</option>
                                <option value="red">Red (Critical)</option>
                            </select>
                        </div>
                    </div>

                    <!-- Follow Up Remarks (Textarea) -->
                    <div class="form-group" style="margin-bottom: 16px;">
                        <label for="remarks" class="form-label">Follow Up Remarks & Discussion Notes *</label>
                        <textarea 
                            id="remarks" 
                            v-model="form.remarks" 
                            rows="3" 
                            class="form-input" 
                            required 
                            placeholder="Enter details of today's phone call, meeting discussion, customer feedback or next action plan..."
                        ></textarea>
                        <div v-if="form.errors.remarks" class="text-error">
                            {{ form.errors.remarks }}
                        </div>
                    </div>

                    <!-- Action buttons -->
                    <div class="entry-actions-footer">
                        <button type="button" @click="clearSelectedCustomer" class="btn btn-secondary">
                            Cancel Selection
                        </button>
                        <button type="submit" class="btn btn-primary" :disabled="form.processing">
                            {{ form.processing ? 'Saving...' : 'Submit Follow Up Entry' }}
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Bottom Panel: Follow Up Logs History Table -->
        <div class="panel">
            <div class="panel-header" style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 16px; margin-bottom: 20px;">
                <h3 class="panel-title">Follow Up History Log</h3>
            </div>

            <!-- Filter Toolbar -->
            <section class="filter-toolbar" style="margin-bottom: 20px;">
                <div class="filter-item">
                    <label class="form-label">Search</label>
                    <input 
                        type="text" 
                        v-model="filtersState.search" 
                        @input="handleFilterChange"
                        placeholder="Customer name, phone, store, remarks..." 
                        class="form-input"
                    />
                </div>

                <div class="filter-item">
                    <label class="form-label">Date From</label>
                    <input 
                        type="date" 
                        v-model="filtersState.date_from" 
                        @change="handleFilterChange" 
                        class="form-input"
                    />
                </div>

                <div class="filter-item">
                    <label class="form-label">Date To</label>
                    <input 
                        type="date" 
                        v-model="filtersState.date_to" 
                        @change="handleFilterChange" 
                        class="form-input"
                    />
                </div>

                <button @click="resetFilters" class="btn btn-secondary" style="height: 46px;">
                    Reset
                </button>
            </section>

            <!-- Follow Up History Table -->
            <div class="table-container">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Follow Up Date</th>
                            <th>Customer Info</th>
                            <th>Location</th>
                            <th>Signal</th>
                            <th>Follow Up Remarks</th>
                            <th>Next Follow Up Date</th>
                            <th>Officer</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr v-for="item in followUps.data" :key="item.id">
                            <td>
                                <strong>{{ formatDate(item.follow_up_date) }}</strong>
                            </td>
                            <td>
                                <div style="font-weight: 600; color: var(--text-primary);">
                                    {{ item.daily_report?.customer_name || 'N/A' }}
                                </div>
                                <div style="font-size: 0.83rem; color: var(--text-secondary);">
                                    📞 {{ item.daily_report?.phone_number || 'N/A' }}
                                </div>
                                <div style="font-size: 0.82rem; color: var(--text-muted);">
                                    🏪 {{ item.daily_report?.store_or_organization_name || 'N/A' }}
                                </div>
                            </td>
                            <td>
                                {{ item.daily_report?.area?.name || 'N/A' }}
                                <div style="font-size: 0.82rem; color: var(--text-muted);">
                                    {{ item.daily_report?.area?.thana?.name || '' }}, {{ item.daily_report?.area?.thana?.district?.name || '' }}
                                </div>
                            </td>
                            <td>
                                <span :class="['signal-badge', item.signal || item.daily_report?.signal]">
                                    {{ (item.signal || item.daily_report?.signal || 'N/A').toUpperCase() }}
                                </span>
                            </td>
                            <td style="max-width: 300px; white-space: pre-line;">
                                {{ item.remarks }}
                            </td>
                            <td>
                                <span v-if="item.next_follow_up_date" style="color: var(--color-indigo); font-weight: 500;">
                                    📅 {{ formatDate(item.next_follow_up_date) }}
                                </span>
                                <span v-else class="text-muted">-</span>
                            </td>
                            <td>
                                {{ item.user?.name || 'N/A' }}
                            </td>
                            <td>
                                <button 
                                    @click="openEditModal(item)" 
                                    class="btn btn-secondary" 
                                    style="padding: 5px 10px; font-size: 0.75rem; display: inline-flex; align-items: center; gap: 4px;"
                                >
                                    ✏️ Edit
                                </button>
                            </td>
                        </tr>
                        <tr v-if="followUps.data.length === 0">
                            <td colspan="8" style="text-align: center; padding: 40px; color: var(--text-muted);">
                                No follow-up entries found.
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <!-- Pagination Links -->
            <div v-if="followUps.links && followUps.links.length > 3" class="pagination-wrapper" style="margin-top: 20px; display: flex; justify-content: flex-end; gap: 4px;">
                <Component
                    :is="link.url ? Link : 'span'"
                    v-for="(link, idx) in followUps.links"
                    :key="idx"
                    :href="link.url"
                    v-html="link.label"
                    :class="['pagination-link', { active: link.active, disabled: !link.url }]"
                />
            </div>
        </div>

        <!-- Edit Followup Modal Popup -->
        <div v-if="editingFollowUp" class="modal-backdrop" @click.self="closeEditModal">
            <div class="modal-card" style="max-width: 550px;">
                <div class="modal-header">
                    <div>
                        <h4 class="modal-title" style="display: flex; align-items: center; gap: 8px;">
                            ✏️ Edit Followup Entry
                        </h4>
                        <div style="font-size: 0.83rem; color: var(--text-secondary); margin-top: 2px;">
                            {{ editingFollowUp.daily_report?.customer_name }} ({{ editingFollowUp.daily_report?.phone_number }})
                        </div>
                    </div>
                    <button type="button" class="btn-close" @click="closeEditModal">&times;</button>
                </div>

                <form @submit.prevent="updateFollowUp">
                    <div class="modal-body">
                        <div class="modal-form-row">
                            <!-- Follow Up Date -->
                            <div class="form-group" style="margin-bottom: 0;">
                                <label class="form-label">Follow Up Date *</label>
                                <input 
                                    type="date" 
                                    v-model="editForm.follow_up_date" 
                                    class="form-input" 
                                    required
                                />
                                <div v-if="editForm.errors.follow_up_date" class="text-error">
                                    {{ editForm.errors.follow_up_date }}
                                </div>
                            </div>

                            <!-- Next Follow Up Date -->
                            <div class="form-group" style="margin-bottom: 0;">
                                <label class="form-label">Next Follow Up Date</label>
                                <input 
                                    type="date" 
                                    v-model="editForm.next_follow_up_date" 
                                    class="form-input" 
                                />
                                <div v-if="editForm.errors.next_follow_up_date" class="text-error">
                                    {{ editForm.errors.next_follow_up_date }}
                                </div>
                            </div>
                        </div>

                        <!-- Update Signal Light -->
                        <div class="form-group" style="margin-bottom: 14px;">
                            <label class="form-label">Update Signal Light</label>
                            <select v-model="editForm.signal" class="form-select">
                                <option value="green">Green (Excellent)</option>
                                <option value="blue">Blue (Stable)</option>
                                <option value="red">Red (Critical)</option>
                            </select>
                        </div>

                        <!-- Follow Up Remarks -->
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="form-label">Follow Up Remarks & Discussion Notes *</label>
                            <textarea 
                                v-model="editForm.remarks" 
                                rows="4" 
                                class="form-input" 
                                required 
                                placeholder="Edit discussion notes..."
                            ></textarea>
                            <div v-if="editForm.errors.remarks" class="text-error">
                                {{ editForm.errors.remarks }}
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" @click="closeEditModal">Cancel</button>
                        <button type="submit" class="btn btn-primary" :disabled="editForm.processing">
                            {{ editForm.processing ? 'Saving...' : 'Update Follow Up' }}
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { Link, useForm, router } from '@inertiajs/vue3';
import axios from 'axios';
import AppLayout from '../Layouts/AppLayout.vue';

const props = defineProps({
    followUps: {
        type: Object,
        required: true
    },
    filters: {
        type: Object,
        default: () => ({})
    }
});

// Search state
const searchQuery = ref('');
const searchResults = ref([]);
const searching = ref(false);
const showSearchResults = ref(false);
const selectedReport = ref(null);

const form = useForm({
    daily_report_id: '',
    follow_up_date: '',
    next_follow_up_date: '',
    remarks: '',
    signal: 'blue'
});

const editingFollowUp = ref(null);
const editForm = useForm({
    follow_up_date: '',
    next_follow_up_date: '',
    remarks: '',
    signal: 'blue'
});

const openEditModal = (item) => {
    editingFollowUp.value = item;
    editForm.follow_up_date = item.follow_up_date ? item.follow_up_date.split('T')[0] : '';
    editForm.next_follow_up_date = item.next_follow_up_date ? item.next_follow_up_date.split('T')[0] : '';
    editForm.remarks = item.remarks;
    editForm.signal = item.signal || item.daily_report?.signal || 'blue';
};

const closeEditModal = () => {
    editingFollowUp.value = null;
    editForm.reset();
};

const updateFollowUp = () => {
    if (!editingFollowUp.value) return;
    editForm.put(`/follow-ups/${editingFollowUp.value.id}`, {
        onSuccess: () => {
            closeEditModal();
        }
    });
};

const filtersState = ref({
    search: props.filters.search || '',
    date_from: props.filters.date_from || '',
    date_to: props.filters.date_to || ''
});

// Auto-fill today's date
const getTodayDate = () => {
    const today = new Date();
    const offset = today.getTimezoneOffset();
    const localDate = new Date(today.getTime() - (offset * 60 * 1000));
    return localDate.toISOString().split('T')[0];
};

onMounted(() => {
    form.follow_up_date = getTodayDate();
});

let searchTimeout = null;
const handleSearchInput = () => {
    if (searchTimeout) clearTimeout(searchTimeout);
    if (!searchQuery.value.trim()) {
        searchResults.value = [];
        showSearchResults.value = false;
        return;
    }

    searchTimeout = setTimeout(async () => {
        searching.value = true;
        try {
            const res = await axios.get('/api/reports/search', {
                params: { q: searchQuery.value.trim() }
            });
            searchResults.value = res.data;
            showSearchResults.value = true;
        } catch (e) {
            console.error('Error searching reports:', e);
        } finally {
            searching.value = false;
        }
    }, 300);
};

const selectCustomer = (report) => {
    selectedReport.value = report;
    form.daily_report_id = report.id;
    form.signal = report.signal || 'blue';
    showSearchResults.value = false;
    searchQuery.value = `${report.customer_name} (${report.phone_number})`;
};

const clearSelectedCustomer = () => {
    selectedReport.value = null;
    form.daily_report_id = '';
    searchQuery.value = '';
    searchResults.value = [];
    showSearchResults.value = false;
};

const submitFollowUp = () => {
    form.post('/follow-ups', {
        onSuccess: () => {
            clearSelectedCustomer();
            form.reset('remarks', 'next_follow_up_date');
            form.follow_up_date = getTodayDate();
        }
    });
};

const formatDate = (dateStr) => {
    if (!dateStr) return '';
    const d = new Date(dateStr);
    return d.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' });
};

let filterTimeout = null;
const handleFilterChange = () => {
    if (filterTimeout) clearTimeout(filterTimeout);
    filterTimeout = setTimeout(() => {
        router.get('/follow-ups', filtersState.value, {
            preserveState: true,
            preserveScroll: true,
            replace: true
        });
    }, 300);
};

const resetFilters = () => {
    filtersState.value = {
        search: '',
        date_from: '',
        date_to: ''
    };
    router.get('/follow-ups', {}, {
        preserveState: true,
        preserveScroll: true
    });
};
</script>

<style scoped>
.search-results-dropdown {
    position: absolute;
    top: calc(100% + 4px);
    left: 0;
    right: 0;
    background-color: #1e293b;
    border: 1px solid var(--color-indigo, #6366f1);
    border-radius: 8px;
    box-shadow: 0 15px 35px -5px rgba(0, 0, 0, 0.8), 0 10px 15px -5px rgba(0, 0, 0, 0.5);
    z-index: 99999;
    max-height: 250px;
    overflow-y: auto;
}

.search-result-item {
    padding: 10px 14px;
    border-bottom: 1px solid var(--border-color, #334155);
    cursor: pointer;
    transition: background 0.15s ease;
}

.search-result-item:last-child {
    border-bottom: none;
}

.search-result-item:hover {
    background: rgba(99, 102, 241, 0.15);
}

.selected-customer-card {
    background: var(--bg-main, #0f172a);
    border: 1px solid var(--border-color, #334155);
    border-radius: 10px;
    padding: 18px;
}

.customer-info-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
    gap: 14px;
    padding-bottom: 14px;
    border-bottom: 1px solid var(--border-color, #334155);
}

.info-label {
    display: block;
    font-size: 0.75rem;
    color: var(--text-secondary, #94a3b8);
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.info-value {
    display: block;
    font-size: 0.95rem;
    color: var(--text-primary, #f8fafc);
    margin-top: 2px;
}

.signal-badge {
    display: inline-block;
    padding: 3px 10px;
    border-radius: 12px;
    font-size: 0.75rem;
    font-weight: 700;
    margin-top: 4px;
}

.signal-badge.green {
    background: rgba(34, 197, 94, 0.2);
    color: #4ade80;
    border: 1px solid rgba(34, 197, 94, 0.4);
}

.signal-badge.blue {
    background: rgba(59, 130, 246, 0.2);
    color: #60a5fa;
    border: 1px solid rgba(59, 130, 246, 0.4);
}

.signal-badge.red {
    background: rgba(239, 68, 68, 0.2);
    color: #f87171;
    border: 1px solid rgba(239, 68, 68, 0.4);
}

.pagination-link {
    padding: 6px 12px;
    border-radius: 6px;
    background: var(--bg-card, #1e293b);
    color: var(--text-primary, #f8fafc);
    border: 1px solid var(--border-color, #334155);
    text-decoration: none;
    font-size: 0.85rem;
}

.form-row-3 {
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 16px;
    margin-bottom: 16px;
}

.modal-form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14px;
    margin-bottom: 14px;
}

.entry-actions-footer {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
}

.pagination-link.active {
    background: var(--color-indigo, #6366f1);
    color: #ffffff;
    border-color: var(--color-indigo, #6366f1);
}

.pagination-link.disabled {
    opacity: 0.4;
    cursor: not-allowed;
}

.modal-backdrop {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(15, 23, 42, 0.8);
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
    border-radius: 12px;
    width: 100%;
    max-width: 550px;
    max-height: 90vh;
    display: flex;
    flex-direction: column;
    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.7);
    overflow: hidden;
}

.modal-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    padding: 16px 20px;
    border-bottom: 1px solid var(--border-color, #334155);
    flex-shrink: 0;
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
}

.modal-body {
    padding: 20px;
    overflow-y: auto;
    max-height: calc(90vh - 130px);
}

.modal-footer {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
    padding: 14px 20px;
    border-top: 1px solid var(--border-color, #334155);
    flex-shrink: 0;
}

@media (max-width: 640px) {
    .form-row-3 {
        grid-template-columns: 1fr;
        gap: 12px;
    }

    .modal-form-row {
        grid-template-columns: 1fr;
        gap: 12px;
    }

    .entry-actions-footer, .modal-footer {
        flex-direction: column-reverse;
        gap: 10px;
    }

    .entry-actions-footer .btn, .modal-footer .btn {
        width: 100%;
        min-height: 44px;
        font-size: 0.95rem;
    }
}
</style>
