<template>
    <AppLayout title="Ready Products" subtitle="Manage software & marketing ready products catalog">
        <!-- Top Action & Search Header -->
        <div class="page-actions-bar">
            <div class="search-box">
                <input 
                    type="text" 
                    v-model="searchTerm" 
                    @input="handleSearch"
                    placeholder="Search ready product name..." 
                    class="form-input"
                />
            </div>
            <button @click="openCreateModal" class="btn btn-primary">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 6px;">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                + Add Ready Product
            </button>
        </div>

        <!-- Main Products Panel -->
        <div class="panel">
            <div class="table-container" v-if="products.data && products.data.length > 0">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th style="width: 60px; text-align: center;">SL</th>
                            <th>Ready Product Name</th>
                            <th>Created By</th>
                            <th>Created Date</th>
                            <th style="width: 150px; text-align: right;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr v-for="(product, index) in products.data" :key="product.id">
                            <td style="font-weight: 700; color: var(--text-secondary); text-align: center;">
                                {{ ((products.current_page - 1) * products.per_page) + index + 1 }}
                            </td>
                            <td style="font-weight: 700; color: var(--text-primary);">
                                {{ product.name }}
                            </td>
                            <td>
                                <span style="font-weight: 500;">{{ product.creator?.name || 'System' }}</span>
                            </td>
                            <td style="color: var(--text-secondary); font-size: 0.85rem;">
                                {{ formatDate(product.created_at) }}
                            </td>
                            <td style="text-align: right;">
                                <div style="display: inline-flex; gap: 8px; justify-content: flex-end;">
                                    <button 
                                        @click="openEditModal(product)" 
                                        class="btn btn-secondary" 
                                        style="padding: 6px 12px; font-size: 0.78rem;"
                                        title="Edit Product Name"
                                    >
                                        ✏️ Edit
                                    </button>
                                    <button 
                                        @click="confirmDelete(product)" 
                                        class="btn btn-danger" 
                                        style="padding: 6px 12px; font-size: 0.78rem; background-color: rgba(239, 68, 68, 0.15); color: #f87171; border: 1px solid rgba(239, 68, 68, 0.3);"
                                        title="Delete Product"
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
                    <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
                </svg>
                <h4 style="font-size: 1.1rem; font-weight: 600; color: var(--text-primary); margin-bottom: 6px;">No Ready Products Found</h4>
                <p style="font-size: 0.88rem; margin-bottom: 16px;">Get started by adding a new ready product name to the catalog.</p>
                <button @click="openCreateModal" class="btn btn-primary">
                    + Add Ready Product
                </button>
            </div>

            <!-- Pagination Links -->
            <div v-if="products.links && products.links.length > 3" class="pagination-wrapper">
                <div class="pagination-bar">
                    <template v-for="(link, i) in products.links" :key="i">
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

        <!-- Create / Edit Modal -->
        <div v-if="showModal" class="modal-backdrop" @click.self="closeModal">
            <div class="modal-card">
                <div class="modal-header">
                    <h3 class="modal-title">
                        {{ isEditing ? 'Edit Ready Product' : 'Add New Ready Product' }}
                    </h3>
                    <button @click="closeModal" class="modal-close-btn" title="Close Modal">&times;</button>
                </div>

                <form @submit.prevent="submitForm">
                    <div class="modal-body">
                        <div class="form-group" style="margin-bottom: 0;">
                            <label for="product_name" class="form-label">Ready Product Name <span style="color: #ef4444;">*</span></label>
                            <input 
                                type="text" 
                                id="product_name"
                                v-model="form.name"
                                class="form-input"
                                placeholder="e.g. ERP Software, Inventory System, School Management"
                                required
                                autofocus
                            />
                            <div v-if="form.errors.name" class="text-error" style="color: #ef4444; font-size: 0.8rem; margin-top: 4px;">
                                {{ form.errors.name }}
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" @click="closeModal" class="btn btn-secondary">Cancel</button>
                        <button type="submit" class="btn btn-primary" :disabled="form.processing">
                            {{ form.processing ? (isEditing ? 'Saving...' : 'Creating...') : (isEditing ? 'Update Product' : 'Save Product') }}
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
                        Are you sure you want to delete <strong style="color: var(--text-primary);">"{{ itemToDelete?.name }}"</strong>? This action cannot be undone.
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
import { ref } from 'vue';
import { Link, useForm, router } from '@inertiajs/vue3';
import AppLayout from '../Layouts/AppLayout.vue';

const props = defineProps({
    products: {
        type: Object,
        required: true
    },
    filters: {
        type: Object,
        default: () => ({})
    }
});

const searchTerm = ref(props.filters.search || '');

const handleSearch = () => {
    router.get('/ready-products', { search: searchTerm.value }, {
        preserveState: true,
        preserveScroll: true
    });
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

// Form and Modal State
const showModal = ref(false);
const isEditing = ref(false);
const editingId = ref(null);

const form = useForm({
    name: ''
});

const openCreateModal = () => {
    isEditing.value = false;
    editingId.value = null;
    form.reset();
    form.clearErrors();
    showModal.value = true;
};

const openEditModal = (product) => {
    isEditing.value = true;
    editingId.value = product.id;
    form.name = product.name;
    form.clearErrors();
    showModal.value = true;
};

const closeModal = () => {
    showModal.value = false;
    form.reset();
    form.clearErrors();
};

const submitForm = () => {
    if (isEditing.value) {
        form.put(`/ready-products/${editingId.value}`, {
            onSuccess: () => closeModal()
        });
    } else {
        form.post('/ready-products', {
            onSuccess: () => closeModal()
        });
    }
};

// Delete Modal State
const showDeleteModal = ref(false);
const itemToDelete = ref(null);

const confirmDelete = (product) => {
    itemToDelete.value = product;
    showDeleteModal.value = true;
};

const closeDeleteModal = () => {
    showDeleteModal.value = false;
    itemToDelete.value = null;
};

const deleteItem = () => {
    if (!itemToDelete.value) return;
    router.delete(`/ready-products/${itemToDelete.value.id}`, {
        onSuccess: () => closeDeleteModal()
    });
};
</script>

<style scoped>
.page-actions-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 16px;
    margin-bottom: 20px;
    flex-wrap: wrap;
}

.search-box {
    flex: 1;
    min-width: 240px;
    max-width: 400px;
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
    max-width: 500px;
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

@media (max-width: 640px) {
    .page-actions-bar {
        flex-direction: column;
        align-items: stretch;
    }
    .search-box {
        max-width: 100%;
    }
}
</style>
