<template>
    <AppLayout title="Daily Marketing Plan" subtitle="Log and track daily targeted ready products for field marketing">
        <!-- Top Filter & Action Bar -->
        <div class="panel" style="margin-bottom: 20px;">
            <div class="filters-bar" style="display: flex; justify-content: space-between; align-items: flex-end; gap: 16px; flex-wrap: wrap;">
                <div style="display: flex; gap: 14px; flex-wrap: wrap; align-items: flex-end; flex: 1;">
                    <!-- Officer Filter (Admins/Managers) -->
                    <div v-if="officers && officers.length > 0" class="filter-group">
                        <label class="form-label" style="font-size: 0.8rem;">Filter by Officer</label>
                        <select v-model="filterOfficerId" @change="applyFilters" class="form-select" style="min-width: 180px;">
                            <option :value="null">-- All Officers --</option>
                            <option v-for="off in officers" :key="off.id" :value="off.id">
                                {{ off.name }}
                            </option>
                        </select>
                    </div>

                    <!-- Date From -->
                    <div class="filter-group">
                        <label class="form-label" style="font-size: 0.8rem;">Date From</label>
                        <input type="date" v-model="filterDateFrom" @change="applyFilters" class="form-input" style="min-width: 140px;" />
                    </div>

                    <!-- Date To -->
                    <div class="filter-group">
                        <label class="form-label" style="font-size: 0.8rem;">Date To</label>
                        <input type="date" v-model="filterDateTo" @change="applyFilters" class="form-input" style="min-width: 140px;" />
                    </div>

                    <button v-if="filterOfficerId || filterDateFrom || filterDateTo" @click="resetFilters" class="btn btn-secondary" style="height: 42px;">
                        Reset
                    </button>
                </div>

                <button @click="openCreateModal" class="btn btn-primary" style="height: 42px; white-space: nowrap;">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 6px;">
                        <line x1="12" y1="5" x2="12" y2="19"></line>
                        <line x1="5" y1="12" x2="19" y2="12"></line>
                    </svg>
                    + New Marketing Plan
                </button>
            </div>
        </div>

        <!-- Plans Table Panel -->
        <div class="panel">
            <div class="table-container" v-if="plans.data && plans.data.length > 0" style="overflow-x: auto; width: 100%; -webkit-overflow-scrolling: touch;">
                <table class="data-table" style="min-width: 700px;">
                    <thead>
                        <tr>
                            <th style="width: 50px; text-align: center;">SL</th>
                            <th style="width: 120px;">Plan Date</th>
                            <th style="width: 180px;">Officer</th>
                            <th>Target Ready Products</th>
                            <th>Notes / Goals</th>
                            <th style="width: 140px; text-align: right;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr v-for="(plan, index) in plans.data" :key="plan.id">
                            <td style="font-weight: 700; color: var(--text-secondary); text-align: center;">
                                {{ ((plans.current_page - 1) * plans.per_page) + index + 1 }}
                            </td>
                            <td style="font-weight: 700; color: var(--color-indigo, #6366f1); white-space: nowrap;">
                                <div>📅 {{ formatDate(plan.plan_date) }}</div>
                                <div style="font-size: 0.75rem; color: var(--text-muted); font-weight: 400; margin-top: 2px;">
                                    ⏰ {{ formatTimeOnly(plan.created_at) }}
                                </div>
                            </td>
                            <td style="font-weight: 600; color: var(--text-primary);">
                                {{ plan.user?.name || 'Unknown Officer' }}
                            </td>
                            <td>
                                <div v-if="plan.work_type === 'official_work'">
                                    <span 
                                        class="badge" 
                                        style="font-size: 0.8rem; padding: 4px 12px; background-color: rgba(245, 158, 11, 0.15); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.35); font-weight: 700;"
                                    >
                                        🏢 Official Work
                                    </span>
                                </div>
                                <div v-else style="display: flex; flex-direction: column; gap: 6px;">
                                    <div 
                                        v-for="prod in plan.ready_products" 
                                        :key="prod.id"
                                        style="display: inline-flex; align-items: center; gap: 6px; font-size: 0.8rem; color: #818cf8;"
                                    >
                                        <span class="badge badge-indigo" style="font-size: 0.78rem; padding: 3px 8px; background-color: rgba(99, 102, 241, 0.15); color: #818cf8; border: 1px solid rgba(99, 102, 241, 0.3);">
                                            📦 {{ prod.name }}
                                        </span>
                                        <span v-if="prod.pivot && prod.pivot.note" style="color: var(--text-secondary); font-size: 0.78rem; font-weight: 500;">
                                            🎯 {{ prod.pivot.note }}
                                        </span>
                                    </div>
                                    <span v-if="!plan.ready_products || plan.ready_products.length === 0" style="color: var(--text-muted); font-size: 0.8rem;">
                                        No products selected
                                    </span>
                                </div>
                            </td>
                            <td style="color: var(--text-secondary); font-size: 0.88rem;">
                                {{ plan.notes || '-' }}
                            </td>
                            <td style="text-align: right;">
                                <div style="display: inline-flex; gap: 8px; justify-content: flex-end;">
                                    <button 
                                        @click="openEditModal(plan)" 
                                        class="btn btn-secondary" 
                                        style="padding: 6px 12px; font-size: 0.78rem;"
                                        title="Edit Marketing Plan"
                                    >
                                        ✏️ Edit
                                    </button>
                                    <button 
                                        @click="confirmDelete(plan)" 
                                        class="btn btn-danger" 
                                        style="padding: 6px 12px; font-size: 0.78rem; background-color: rgba(239, 68, 68, 0.15); color: #f87171; border: 1px solid rgba(239, 68, 68, 0.3);"
                                        title="Delete Plan"
                                    >
                                        🗑️ Delete
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div v-else style="text-align: center; padding: 50px 20px; color: var(--text-secondary);">
                <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="margin-bottom: 12px; opacity: 0.5;">
                    <polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon>
                </svg>
                <h4 style="font-size: 1.1rem; font-weight: 600; color: var(--text-primary); margin-bottom: 6px;">No Marketing Plans Found</h4>
                <p style="font-size: 0.88rem; margin-bottom: 16px;">Create your daily marketing plan by selecting the ready products you intend to market today.</p>
                <button @click="openCreateModal" class="btn btn-primary">
                    + New Marketing Plan
                </button>
            </div>

            <!-- Pagination Links -->
            <div v-if="plans.links && plans.links.length > 3" class="pagination-wrapper">
                <div class="pagination-bar">
                    <template v-for="(link, i) in plans.links" :key="i">
                        <span v-if="!link.url" class="pagination-item disabled" v-html="link.label"></span>
                        <Link 
                            v-else 
                            :href="link.url" 
                            class="pagination-item"
                            :class="{ active: link.active }" 
                            v-html="link.label"
                            preserve-scroll
                        />
                    </template>
                </div>
            </div>
        </div>

        <!-- Create / Edit Marketing Plan Modal -->
        <div v-if="showModal" class="modal-backdrop" @click.self="closeModal">
            <div class="modal-card" style="max-width: 580px; width: 95%; max-height: 85vh; display: flex; flex-direction: column; overflow: hidden;">
                <div class="modal-header" style="flex-shrink: 0;">
                    <h3 class="modal-title">
                        {{ isEditing ? 'Edit Marketing Plan' : 'New Daily Marketing Plan' }}
                    </h3>
                    <button @click="closeModal" class="modal-close-btn" title="Close Modal">&times;</button>
                </div>

                <form @submit.prevent="submitForm" style="display: flex; flex-direction: column; flex: 1; overflow: hidden;">
                    <div class="modal-body" style="padding: 20px; overflow-y: auto; flex: 1; display: flex; flex-direction: column; gap: 18px;">
                        <!-- Work Type Toggle Tabs -->
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="form-label">Work Type <span style="color: #ef4444;">*</span></label>
                            <div class="work-type-toggle" style="display: flex; gap: 10px;">
                                <button 
                                    type="button" 
                                    @click="form.work_type = 'field_marketing'"
                                    :style="{
                                        backgroundColor: form.work_type === 'field_marketing' ? 'rgba(99, 102, 241, 0.25)' : 'rgba(15, 23, 42, 0.4)',
                                        borderColor: form.work_type === 'field_marketing' ? 'var(--color-indigo, #6366f1)' : 'var(--border-color)',
                                        color: form.work_type === 'field_marketing' ? '#818cf8' : 'var(--text-secondary)'
                                    }"
                                    style="flex: 1; padding: 10px; border-radius: 8px; border: 1px solid; font-weight: 600; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 6px; transition: all 0.2s;"
                                >
                                    <span>🌐 Field Marketing</span>
                                </button>
                                <button 
                                    type="button" 
                                    @click="form.work_type = 'official_work'"
                                    :style="{
                                        backgroundColor: form.work_type === 'official_work' ? 'rgba(245, 158, 11, 0.25)' : 'rgba(15, 23, 42, 0.4)',
                                        borderColor: form.work_type === 'official_work' ? '#f59e0b' : 'var(--border-color)',
                                        color: form.work_type === 'official_work' ? '#fbbf24' : 'var(--text-secondary)'
                                    }"
                                    style="flex: 1; padding: 10px; border-radius: 8px; border: 1px solid; font-weight: 600; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 6px; transition: all 0.2s;"
                                >
                                    <span>🏢 Official Work</span>
                                </button>
                            </div>
                        </div>

                        <!-- Date Input -->
                        <div class="form-group" style="margin-bottom: 0;">
                            <label for="plan_date" class="form-label">Marketing Plan Date <span style="color: #ef4444;">*</span></label>
                            <input 
                                type="date" 
                                id="plan_date" 
                                v-model="form.plan_date" 
                                class="form-input" 
                                required
                            />
                            <div v-if="form.errors.plan_date" class="text-error" style="color: #ef4444; font-size: 0.8rem; margin-top: 4px;">
                                {{ form.errors.plan_date }}
                            </div>
                        </div>

                        <!-- Target Ready Products (Multi-select Search & Tag Chips) -->
                        <div v-if="form.work_type === 'field_marketing'" class="form-group" style="margin-bottom: 0;">
                            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px;">
                                <label class="form-label" style="margin-bottom: 0;">
                                    Target Ready Products <span style="color: #ef4444;">*</span> 
                                    <span style="font-size: 0.78rem; color: var(--text-secondary); font-weight: 400;">(Search & select 1 or multiple)</span>
                                </label>

                                <!-- Inline + Add Product Button -->
                                <button 
                                    type="button" 
                                    @click="openInlineProductModal"
                                    class="btn-add-inline"
                                    title="Add New Ready Product to Catalog"
                                    style="padding: 2px 8px; font-size: 0.78rem; display: flex; align-items: center; gap: 4px;"
                                >
                                    <span>+</span> Add Product
                                </button>
                            </div>

                            <!-- Selected Products Chips Tag Container with [✕] Button -->
                            <div v-if="selectedProductsList.length > 0" class="selected-products-tags" style="display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 12px; padding: 10px; background: rgba(15, 23, 42, 0.5); border: 1px solid var(--border-color); border-radius: 8px;">
                                <div 
                                    v-for="prod in selectedProductsList" 
                                    :key="prod.id"
                                    class="product-selected-tag"
                                    style="display: inline-flex; align-items: center; gap: 6px; padding: 6px 12px; background: rgba(99, 102, 241, 0.2); border: 1px solid var(--color-indigo, #6366f1); border-radius: 20px; color: #818cf8; font-size: 0.85rem; font-weight: 600;"
                                >
                                    <span>📦 {{ prod.name }}</span>
                                    <button 
                                        type="button" 
                                        @click="removeSelectedProduct(prod.id)"
                                        style="background: none; border: none; color: #f87171; cursor: pointer; font-size: 0.95rem; font-weight: 700; padding: 0 0 0 4px; line-height: 1;"
                                        title="Remove this product"
                                    >
                                        ✕
                                    </button>
                                </div>
                            </div>

                            <!-- Search Input & Dropdown Menu (Always right under chips for instant access) -->
                            <div style="position: relative; margin-bottom: 14px;">
                                <input 
                                    type="text" 
                                    v-model="productSearchTerm" 
                                    @click="toggleSearchDropdown"
                                    @input="isSearchDropdownOpen = true"
                                    @keydown.enter.prevent="handleSearchEnter"
                                    placeholder="🔍 Type product name (e.g. Academic, POS) to search & add..." 
                                    class="form-input" 
                                    style="padding: 10px 14px; font-size: 0.88rem; background: rgba(15, 23, 42, 0.7); cursor: pointer;"
                                />

                                <!-- Dropdown results list -->
                                <div 
                                    v-if="isSearchDropdownOpen && (availableFilteredProducts.length > 0 || productSearchTerm.trim())" 
                                    class="search-dropdown-menu"
                                    style="position: relative; margin-top: 6px; width: 100%; background: rgba(15, 23, 42, 0.95); border: 1px solid var(--color-indigo, #6366f1); border-radius: 8px; max-height: 180px; overflow-y: auto; box-shadow: 0 8px 20px rgba(0,0,0,0.4);"
                                >
                                    <div 
                                        v-for="prod in availableFilteredProducts" 
                                        :key="prod.id"
                                        @click="selectProduct(prod)"
                                        style="padding: 10px 14px; cursor: pointer; font-size: 0.88rem; color: var(--text-primary); border-bottom: 1px solid rgba(255,255,255,0.05); display: flex; justify-content: space-between; align-items: center;"
                                        class="dropdown-item"
                                    >
                                        <span>📦 {{ prod.name }}</span>
                                        <span style="font-size: 0.78rem; color: var(--color-indigo, #818cf8); font-weight: 600;">+ Select</span>
                                    </div>

                                    <div 
                                        v-if="productSearchTerm.trim() && !availableFilteredProducts.some(p => p.name.toLowerCase() === productSearchTerm.trim().toLowerCase())"
                                        @click="openInlineProductModal"
                                        style="padding: 10px 14px; cursor: pointer; font-size: 0.88rem; color: var(--color-indigo, #818cf8); font-weight: 600; background: rgba(99,102,241,0.1);"
                                    >
                                        + Create & Add "{{ productSearchTerm.trim() }}"
                                    </div>
                                </div>
                            </div>

                            <!-- Dedicated Target Notes per Selected Product -->
                            <div v-if="selectedProductsList.length > 0" style="margin-bottom: 14px; display: flex; flex-direction: column; gap: 10px;">
                                <div 
                                    v-for="prod in selectedProductsList" 
                                    :key="prod.id"
                                    style="padding: 10px 12px; background: rgba(15, 23, 42, 0.6); border: 1px solid rgba(99, 102, 241, 0.3); border-radius: 8px;"
                                >
                                    <div style="font-size: 0.82rem; font-weight: 700; color: #818cf8; margin-bottom: 4px; display: flex; justify-content: space-between; align-items: center;">
                                        <span>🎯 Target Institution for: {{ prod.name }}</span>
                                    </div>
                                    <input 
                                        type="text" 
                                        v-model="form.product_notes[prod.id]"
                                        placeholder="Type target institution name..." 
                                        class="form-input" 
                                        style="font-size: 0.83rem; padding: 7px 12px; background: rgba(0, 0, 0, 0.3);"
                                    />
                                </div>
                            </div>

                            <div v-if="form.errors.product_ids" class="text-error" style="color: #ef4444; font-size: 0.8rem; margin-top: 4px;">
                                {{ form.errors.product_ids }}
                            </div>
                        </div>

                        <!-- Official Work Details / Description (Only required when Official Work is selected) -->
                        <div v-if="form.work_type === 'official_work'" class="form-group" style="margin-bottom: 0;">
                            <label for="notes" class="form-label">
                                Official Work Details / Description <span style="color: #ef4444;">*</span>
                            </label>
                            <textarea 
                                id="notes" 
                                v-model="form.notes" 
                                class="form-input" 
                                rows="3"
                                placeholder="e.g. Working in office today on customer database updates, report preparation & phone followups."
                                required
                            ></textarea>
                            <div v-if="form.errors.notes" class="text-error" style="color: #ef4444; font-size: 0.8rem; margin-top: 4px;">
                                {{ form.errors.notes }}
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer" style="flex-shrink: 0; background-color: #1e293b; border-top: 1px solid var(--border-color, rgba(255,255,255,0.1)); padding: 16px 20px; display: flex; justify-content: flex-end; gap: 10px;">
                        <button type="button" @click="closeModal" class="btn btn-secondary">Cancel</button>
                        <button type="submit" class="btn btn-primary" :disabled="form.processing">
                            {{ form.processing ? (isEditing ? 'Saving...' : 'Submitting...') : (isEditing ? 'Update Plan' : 'Submit Marketing Plan') }}
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Quick Inline Create Product Sub-Modal -->
        <div v-if="showInlineProductModal" class="modal-backdrop" style="z-index: 1050;" @click.self="closeInlineProductModal">
            <div class="modal-card modal-sm">
                <div class="modal-header">
                    <h3 class="modal-title">+ Add Ready Product</h3>
                    <button @click="closeInlineProductModal" class="modal-close-btn">&times;</button>
                </div>
                <form @submit.prevent="saveInlineProduct">
                    <div class="modal-body">
                        <div class="form-group" style="margin-bottom: 0;">
                            <label for="new_product_name" class="form-label">Product Name <span style="color: #ef4444;">*</span></label>
                            <input 
                                type="text" 
                                id="new_product_name"
                                v-model="newProductName"
                                class="form-input"
                                placeholder="e.g. ERP System, Pharmacy Software"
                                required
                                autofocus
                            />
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" @click="closeInlineProductModal" class="btn btn-secondary">Cancel</button>
                        <button type="submit" class="btn btn-primary" :disabled="isSavingProduct">
                            {{ isSavingProduct ? 'Adding...' : 'Add & Select' }}
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Delete Confirmation Modal -->
        <div v-if="showDeleteModal" class="modal-backdrop" @click.self="closeDeleteModal">
            <div class="modal-card modal-sm">
                <div class="modal-header">
                    <h3 class="modal-title" style="color: #ef4444;">Confirm Delete</h3>
                    <button @click="closeDeleteModal" class="modal-close-btn">&times;</button>
                </div>
                <div class="modal-body">
                    <p style="color: var(--text-secondary); font-size: 0.9rem;">
                        Are you sure you want to delete the marketing plan for <strong style="color: var(--text-primary);">{{ itemToDelete ? formatDate(itemToDelete.plan_date) : '' }}</strong>? This action cannot be undone.
                    </p>
                </div>
                <div class="modal-footer">
                    <button type="button" @click="closeDeleteModal" class="btn btn-secondary">Cancel</button>
                    <button type="button" @click="deleteItem" class="btn btn-danger" style="background-color: #ef4444; color: #fff;">
                        Yes, Delete
                    </button>
                </div>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { ref, watch, computed } from 'vue';
import { Link, useForm, router } from '@inertiajs/vue3';
import AppLayout from '../Layouts/AppLayout.vue';

const props = defineProps({
    plans: {
        type: Object,
        required: true
    },
    readyProducts: {
        type: Array,
        default: () => []
    },
    officers: {
        type: Array,
        default: () => []
    },
    filters: {
        type: Object,
        default: () => ({})
    }
});

const filterOfficerId = ref(props.filters.user_id || null);
const filterDateFrom = ref(props.filters.date_from || '');
const filterDateTo = ref(props.filters.date_to || '');

const applyFilters = () => {
    router.get('/marketing-plans', {
        user_id: filterOfficerId.value,
        date_from: filterDateFrom.value,
        date_to: filterDateTo.value
    }, {
        preserveState: true,
        preserveScroll: true
    });
};

const resetFilters = () => {
    filterOfficerId.value = null;
    filterDateFrom.value = '';
    filterDateTo.value = '';
    router.get('/marketing-plans');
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

// Local products list for inline additions & search filter
const localProducts = ref([...props.readyProducts]);
const productSearchTerm = ref('');
const isSearchDropdownOpen = ref(false);

const toggleSearchDropdown = () => {
    isSearchDropdownOpen.value = !isSearchDropdownOpen.value;
};

watch(() => props.readyProducts, (newVal) => {
    localProducts.value = [...newVal];
    // If a new product was added, auto-select it if it's the latest
    if (newVal.length > 0) {
        const latest = newVal[newVal.length - 1];
        if (latest && !form.product_ids.includes(latest.id)) {
            form.product_ids.push(latest.id);
        }
    }
}, { deep: true });

// Selected Products objects array for tags display
const selectedProductsList = computed(() => {
    return localProducts.value.filter(p => form.product_ids.includes(p.id));
});

// Products available to select in dropdown (Case-insensitive matching)
const availableFilteredProducts = computed(() => {
    const unselected = localProducts.value.filter(p => !form.product_ids.includes(p.id));
    if (!productSearchTerm.value.trim()) return unselected;
    const query = productSearchTerm.value.toLowerCase().trim();
    return unselected.filter(p => (p.name || '').toLowerCase().includes(query));
});

const selectProduct = (product) => {
    if (!form.product_ids.includes(product.id)) {
        form.product_ids.push(product.id);
        if (!form.product_notes[product.id]) {
            form.product_notes[product.id] = '';
        }
    }
    productSearchTerm.value = '';
    isSearchDropdownOpen.value = false;
};

const handleSearchEnter = () => {
    if (availableFilteredProducts.value.length > 0) {
        selectProduct(availableFilteredProducts.value[0]);
    } else if (productSearchTerm.value.trim()) {
        openInlineProductModal();
    }
};

const removeSelectedProduct = (productId) => {
    form.product_ids = form.product_ids.filter(id => id !== productId);
    delete form.product_notes[productId];
};

// Form & Modal State
const showModal = ref(false);
const isEditing = ref(false);
const editingId = ref(null);

const getTodayString = () => {
    const today = new Date();
    return today.toISOString().split('T')[0];
};

const form = useForm({
    plan_date: getTodayString(),
    work_type: 'field_marketing',
    product_ids: [],
    product_notes: {},
    notes: ''
});

const openCreateModal = () => {
    isEditing.value = false;
    editingId.value = null;
    form.reset();
    form.plan_date = getTodayString();
    form.work_type = 'field_marketing';
    form.product_ids = [];
    form.product_notes = {};
    form.notes = '';
    productSearchTerm.value = '';
    isSearchDropdownOpen.value = false;
    form.clearErrors();
    showModal.value = true;
};

const openEditModal = (plan) => {
    isEditing.value = true;
    editingId.value = plan.id;
    form.clearErrors();
    
    // Format plan_date for input type="date"
    const dateVal = plan.plan_date ? plan.plan_date.split('T')[0] : getTodayString();
    form.plan_date = dateVal;
    form.work_type = plan.work_type || 'field_marketing';
    form.product_ids = plan.ready_products ? plan.ready_products.map(p => p.id) : [];
    
    const notesMap = {};
    if (plan.ready_products) {
        plan.ready_products.forEach(p => {
            notesMap[p.id] = (p.pivot && p.pivot.note) ? p.pivot.note : '';
        });
    }
    form.product_notes = notesMap;
    form.notes = plan.notes || '';
    
    showModal.value = true;
};

const closeModal = () => {
    showModal.value = false;
    form.reset();
    form.clearErrors();
};

const submitForm = () => {
    if (isEditing.value) {
        form.put(`/marketing-plans/${editingId.value}`, {
            onSuccess: () => closeModal()
        });
    } else {
        form.post('/marketing-plans', {
            onSuccess: () => closeModal()
        });
    }
};

// Inline Add Product Modal State
const showInlineProductModal = ref(false);
const newProductName = ref('');
const isSavingProduct = ref(false);

const openInlineProductModal = () => {
    newProductName.value = productSearchTerm.value.trim() || '';
    showInlineProductModal.value = true;
};

const closeInlineProductModal = () => {
    showInlineProductModal.value = false;
    newProductName.value = '';
};

const saveInlineProduct = () => {
    if (!newProductName.value.trim()) return;
    isSavingProduct.value = true;

    router.post('/ready-products', {
        name: newProductName.value.trim()
    }, {
        preserveScroll: true,
        onSuccess: () => {
            isSavingProduct.value = false;
            closeInlineProductModal();
        },
        onError: () => {
            isSavingProduct.value = false;
        }
    });
};

// Delete Confirmation State
const showDeleteModal = ref(false);
const itemToDelete = ref(null);

const confirmDelete = (plan) => {
    itemToDelete.value = plan;
    showDeleteModal.value = true;
};

const closeDeleteModal = () => {
    showDeleteModal.value = false;
    itemToDelete.value = null;
};

const deleteItem = () => {
    if (!itemToDelete.value) return;
    router.delete(`/marketing-plans/${itemToDelete.value.id}`, {
        onSuccess: () => closeDeleteModal()
    });
};
</script>

<style scoped>
/* Checkbox Products Grid Chips */
.products-checkbox-grid {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    margin-top: 6px;
    max-height: 200px;
    overflow-y: auto;
    padding: 8px;
    background: rgba(15, 23, 42, 0.4);
    border: 1px solid var(--border-color, rgba(255,255,255,0.1));
    border-radius: 8px;
}

.product-chip {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 14px;
    border-radius: 20px;
    background-color: rgba(255, 255, 255, 0.04);
    border: 1px solid rgba(255, 255, 255, 0.1);
    color: var(--text-secondary, #94a3b8);
    font-size: 0.85rem;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.18s ease-in-out;
    user-select: none;
}

.product-chip:hover {
    border-color: rgba(99, 102, 241, 0.4);
    color: #fff;
    background-color: rgba(99, 102, 241, 0.1);
}

.product-chip.selected {
    background-color: rgba(99, 102, 241, 0.2);
    border-color: var(--color-indigo, #6366f1);
    color: #818cf8;
    font-weight: 600;
    box-shadow: 0 0 10px rgba(99, 102, 241, 0.2);
}

.chip-icon {
    font-size: 0.85rem;
    font-weight: 700;
}

/* Modal Styles */
.modal-backdrop {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background-color: rgba(15, 23, 42, 0.75);
    backdrop-filter: blur(4px);
    z-index: 999;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.modal-card {
    background-color: #1e293b;
    border: 1px solid var(--border-color, rgba(255,255,255,0.1));
    border-radius: 12px;
    width: 100%;
    max-width: 580px;
    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.5), 0 10px 10px -5px rgba(0, 0, 0, 0.3);
    overflow: hidden;
    animation: modalSlide 0.25s ease-out;
}

.modal-card.modal-sm {
    max-width: 420px;
}

@keyframes modalSlide {
    from {
        opacity: 0;
        transform: translateY(-20px) scale(0.97);
    }
    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}

.modal-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 16px 20px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.08);
}

.modal-title {
    font-size: 1.1rem;
    font-weight: 700;
    color: var(--text-primary, #f8fafc);
    margin: 0;
}

.modal-close-btn {
    background: none;
    border: none;
    color: var(--text-secondary, #94a3b8);
    font-size: 1.5rem;
    cursor: pointer;
    line-height: 1;
    padding: 0;
}

.modal-close-btn:hover {
    color: #fff;
}

.modal-body {
    padding: 20px;
}

.modal-footer {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    padding: 16px 20px;
    background-color: rgba(15, 23, 42, 0.3);
    border-top: 1px solid rgba(255, 255, 255, 0.08);
}

/* Btn Add Inline */
.btn-add-inline {
    background: rgba(99, 102, 241, 0.15);
    color: #818cf8;
    border: 1px solid rgba(99, 102, 241, 0.3);
    border-radius: 6px;
    cursor: pointer;
    font-weight: 600;
    transition: all 0.2s;
}
.btn-add-inline:hover {
    background: rgba(99, 102, 241, 0.3);
    color: #fff;
}

/* Pagination styles */
.pagination-link {
    padding: 6px 12px;
    border-radius: 6px;
    background: rgba(255,255,255,0.03);
    border: 1px solid rgba(255,255,255,0.08);
    color: var(--text-secondary);
    font-size: 0.82rem;
    text-decoration: none;
}
.pagination-link.active {
    background-color: var(--color-accent, #6366f1);
    color: white;
    font-weight: 700;
    border-color: var(--color-accent, #6366f1);
}
.pagination-link.disabled {
    opacity: 0.4;
    cursor: not-allowed;
}
</style>
