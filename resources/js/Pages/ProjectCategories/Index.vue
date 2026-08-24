<template>
    <AppLayout title="Project Categories" subtitle="Manage project categories for daily reporting">
        <div class="categories-grid">
            <!-- Categories List Panel -->
            <div class="panel">
                <div class="panel-header">
                    <h3 class="panel-title">Active Categories</h3>
                </div>

                <div class="table-container">
                    <table class="categories-table">
                        <thead>
                            <tr>
                                <th>Category Name</th>
                                <th>Report Count</th>
                                <th>Created By</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="category in categories" :key="category.id">
                                <td style="font-weight: 600;">{{ category.name }}</td>
                                <td>
                                    <span class="badge badge-indigo" style="font-weight: 800;">
                                        {{ category.reports_count }} reports
                                    </span>
                                </td>
                                <td>{{ category.creator?.name || 'System Seeder' }}</td>
                            </tr>
                            <tr v-if="categories.length === 0">
                                <td colspan="3" style="text-align: center; padding: 30px; color: var(--text-secondary);">
                                    No project categories found.
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Category Creation Panel (Managers and Admins Only) -->
            <div class="panel" v-if="canManage">
                <div class="panel-header">
                    <h3 class="panel-title">New Category</h3>
                </div>

                <form @submit.prevent="submit">
                    <div class="form-group">
                        <label for="name" class="form-label">Category Name</label>
                        <input 
                            type="text" 
                            id="name" 
                            v-model="form.name" 
                            class="form-input" 
                            required 
                            placeholder="e.g. ERP Management"
                        />
                        <div v-if="form.errors.name" class="text-error">
                            {{ form.errors.name }}
                        </div>
                    </div>

                    <button 
                        type="submit" 
                        class="btn btn-primary create-cat-btn"
                        :disabled="form.processing"
                    >
                        {{ form.processing ? 'Creating...' : 'Create Category' }}
                    </button>
                </form>
            </div>
            
            <!-- Access restricted note -->
            <div class="panel" v-else style="display: flex; flex-direction: column; justify-content: center; align-items: center; text-align: center; padding: 40px;">
                <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="var(--text-muted)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-bottom: 16px;"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                <h4 style="font-family: var(--font-heading); font-size: 1.1rem; margin-bottom: 8px;">Access Restricted</h4>
                <p style="color: var(--text-secondary); font-size: 0.85rem;">
                    Only administrators and marketing managers have permissions to create new project categories.
                </p>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { useForm } from '@inertiajs/vue3';
import AppLayout from '../Layouts/AppLayout.vue';

const props = defineProps({
    categories: {
        type: Array,
        required: true
    },
    canManage: {
        type: Boolean,
        default: false
    }
});

const form = useForm({
    name: ''
});

const submit = () => {
    form.post('/categories', {
        onSuccess: () => {
            form.reset();
        }
    });
};
</script>

<style scoped>
.categories-grid {
    display: grid;
    grid-template-columns: 1.6fr 1fr;
    gap: 24px;
    align-items: start;
    width: 100%;
    max-width: 100%;
}

.table-container {
    overflow-x: auto;
    -webkit-overflow-scrolling: touch;
    width: 100%;
    max-width: 100%;
}

.categories-table {
    width: 100%;
    min-width: 0;
    border-collapse: collapse;
    text-align: left;
}

.categories-table th {
    padding: 16px 20px;
    border-bottom: 2px solid var(--border-color, #334155);
    font-weight: 600;
    color: var(--text-secondary, #94a3b8);
    font-size: 0.85rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.categories-table td {
    padding: 16px 20px;
    border-bottom: 1px solid var(--border-color, #334155);
    font-size: 0.95rem;
}

.categories-table tbody tr:hover {
    background-color: rgba(255, 255, 255, 0.02);
}

.create-cat-btn {
    width: 100%;
    min-height: 48px;
    font-size: 0.95rem;
    font-weight: 700;
    margin-top: 10px;
}

@media (max-width: 900px) {
    .categories-grid {
        grid-template-columns: 1fr;
        gap: 20px;
        width: 100%;
    }

    .categories-table th, .categories-table td {
        padding: 12px 10px;
        font-size: 0.88rem;
    }
}
</style>
