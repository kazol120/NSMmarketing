<template>
    <AppLayout title="User Accounts Control" subtitle="Create and manage user accounts and RBAC assignments">
        <div class="content-grid-2">
            <!-- User List Panel -->
            <div class="panel">
                <div class="panel-header">
                    <h3 class="panel-title">Active Team Members</h3>
                </div>

                <div class="table-container">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Assigned Role</th>
                                <th>Date Added</th>
                                <th style="width: 80px; text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="user in users" :key="user.id">
                                <td style="font-weight: 600;">{{ user.name }}</td>
                                <td>{{ user.email }}</td>
                                <td>
                                    <span v-for="role in user.roles" :key="role.id" :class="['badge', getRoleBadgeClass(role.slug)]" style="margin-right: 6px;">
                                        {{ getRoleLabel(role.slug) }}
                                    </span>
                                </td>
                                <td style="font-size: 0.85rem; color: var(--text-secondary);">
                                    {{ formatDate(user.created_at) }}
                                </td>
                                <td style="text-align: right;">
                                    <button 
                                        @click="startEdit(user)" 
                                        class="btn btn-secondary" 
                                        style="padding: 6px 12px; font-size: 0.78rem;"
                                    >
                                        Edit
                                    </button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Create / Edit User Panel -->
            <div class="panel">
                <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 12px; margin-bottom: 20px;">
                    <h3 class="panel-title">
                        {{ isEditing ? 'Edit Team Member' : 'Add Team Member' }}
                    </h3>
                </div>

                <!-- Success Toast Alert -->
                <div 
                    v-if="$page.props.flash.success" 
                    style="margin-bottom: 20px; padding: 12px 16px; background-color: var(--color-green-glow); border: 1px solid var(--color-green); border-radius: var(--radius-sm); color: var(--text-primary); font-size: 0.9rem; font-weight: 500;"
                >
                    ✅ {{ $page.props.flash.success }}
                </div>

                <form @submit.prevent="submit">
                    <!-- Name -->
                    <div class="form-group">
                        <label for="name" class="form-label">Full Name *</label>
                        <input 
                            type="text" 
                            id="name" 
                            v-model="form.name" 
                            class="form-input" 
                            required 
                            placeholder="e.g. David Miller"
                        />
                        <div v-if="form.errors.name" class="text-error" style="color: var(--color-red); font-size: 0.78rem; margin-top: 4px;">
                            {{ form.errors.name }}
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="form-group">
                        <label for="email" class="form-label">Email Address *</label>
                        <input 
                            type="email" 
                            id="email" 
                            v-model="form.email" 
                            class="form-input" 
                            required 
                            placeholder="e.g. david@nsm.com"
                        />
                        <div v-if="form.errors.email" class="text-error" style="color: var(--color-red); font-size: 0.78rem; margin-top: 4px;">
                            {{ form.errors.email }}
                        </div>
                    </div>

                    <!-- Password -->
                    <div class="form-group">
                        <label for="password" class="form-label">
                            Password <span v-if="!isEditing">*</span>
                        </label>
                        <input 
                            type="password" 
                            id="password" 
                            v-model="form.password" 
                            class="form-input" 
                            :required="!isEditing"
                            placeholder="Min 8 characters"
                        />
                        <p v-if="isEditing" style="font-size: 0.75rem; color: var(--text-muted); margin-top: 4px;">
                            Leave password blank to keep current credentials
                        </p>
                        <div v-if="form.errors.password" class="text-error" style="color: var(--color-red); font-size: 0.78rem; margin-top: 4px;">
                            {{ form.errors.password }}
                        </div>
                    </div>

                    <!-- Role Select -->
                    <div class="form-group" style="margin-bottom: 24px;">
                        <label for="role" class="form-label">Assign Role *</label>
                        <select 
                            id="role" 
                            v-model="form.role_slug" 
                            class="form-select" 
                            required
                        >
                            <option value="" disabled>Select User Role</option>
                            <option v-for="role in roles" :key="role.id" :value="role.slug">
                                {{ role.name }}
                            </option>
                        </select>
                        <div v-if="form.errors.role_slug" class="text-error" style="color: var(--color-red); font-size: 0.78rem; margin-top: 4px;">
                            {{ form.errors.role_slug }}
                        </div>
                    </div>

                    <button 
                        type="submit" 
                        class="btn btn-primary" 
                        style="width: 100%; margin-top: 10px;"
                        :disabled="form.processing"
                    >
                        {{ form.processing ? (isEditing ? 'Saving...' : 'Creating...') : (isEditing ? 'Save Changes' : 'Create Account') }}
                    </button>

                    <button 
                        v-if="isEditing"
                        type="button" 
                        @click="cancelEdit"
                        class="btn btn-secondary" 
                        style="width: 100%; margin-top: 10px;"
                    >
                        Cancel
                    </button>
                </form>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { ref } from 'vue';
import { useForm } from '@inertiajs/vue3';
import AppLayout from '../Layouts/AppLayout.vue';

const props = defineProps({
    users: {
        type: Array,
        required: true
    },
    roles: {
        type: Array,
        required: true
    }
});

const isEditing = ref(false);
const editingUserId = ref(null);

const form = useForm({
    name: '',
    email: '',
    password: '',
    role_slug: ''
});

const startEdit = (user) => {
    isEditing.value = true;
    editingUserId.value = user.id;
    form.clearErrors();
    form.name = user.name;
    form.email = user.email;
    form.password = '';
    form.role_slug = user.roles && user.roles.length > 0 ? user.roles[0].slug : '';
};

const cancelEdit = () => {
    isEditing.value = false;
    editingUserId.value = null;
    form.reset();
    form.clearErrors();
};

const submit = () => {
    if (isEditing.value) {
        form.put(`/users/${editingUserId.value}`, {
            onSuccess: () => {
                cancelEdit();
            }
        });
    } else {
        form.post('/users', {
            onSuccess: () => {
                form.reset();
            }
        });
    }
};

const getRoleBadgeClass = (slug) => {
    if (slug === 'admin') return 'badge-indigo';
    if (slug === 'manager') return 'badge-indigo';
    return 'badge-secondary';
};

const getRoleLabel = (slug) => {
    const labels = {
        'admin': 'Admin',
        'manager': 'Manager',
        'marketing': 'Marketing'
    };
    return labels[slug] || slug;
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
