<template>
    <AppLayout title="My Profile" subtitle="Manage your account details and security settings">
        <div class="profile-container">
            <div class="panel">
                <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 12px; margin-bottom: 24px;">
                    <h3 class="panel-title" style="font-size: 1.1rem; display: flex; align-items: center; gap: 8px;">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" class="text-indigo"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                        Profile Information
                    </h3>
                </div>

                <!-- Success Toast Alert -->
                <div 
                    v-if="$page.props.flash.success" 
                    style="margin-bottom: 20px; padding: 12px 16px; background-color: var(--color-green-glow); border: 1px solid var(--color-green); border-radius: var(--radius-sm); color: var(--text-primary); font-size: 0.9rem; font-weight: 500;"
                >
                    ✅ {{ $page.props.flash.success }}
                </div>

                <form @submit.prevent="submit" style="display: flex; flex-direction: column; gap: 16px;">
                    <!-- Row 1: Name & Email -->
                    <div class="form-row-2">
                        <div>
                            <label for="name" class="form-label">Full Name</label>
                            <input 
                                type="text" 
                                id="name" 
                                v-model="form.name" 
                                required 
                                class="form-input"
                                :class="{ 'has-error': form.errors.name }"
                                placeholder="Enter your full name"
                            />
                            <span v-if="form.errors.name" class="form-error-msg" style="color: var(--color-red); font-size: 0.78rem; margin-top: 4px; display: block;">
                                {{ form.errors.name }}
                            </span>
                        </div>

                        <div>
                            <label for="email" class="form-label">Email Address</label>
                            <input 
                                type="email" 
                                id="email" 
                                v-model="form.email" 
                                required 
                                class="form-input"
                                :class="{ 'has-error': form.errors.email }"
                                placeholder="Enter your email address"
                            />
                            <span v-if="form.errors.email" class="form-error-msg" style="color: var(--color-red); font-size: 0.78rem; margin-top: 4px; display: block;">
                                {{ form.errors.email }}
                            </span>
                        </div>
                    </div>

                    <div style="border-top: 1px solid var(--border-color); margin: 4px 0; padding-top: 12px;">
                        <h4 style="font-size: 0.9rem; font-weight: 600; color: var(--text-primary); margin-bottom: 2px;">Update Password (Optional)</h4>
                        <p style="font-size: 0.75rem; color: var(--text-muted);">Leave blank if you do not wish to change password.</p>
                    </div>

                    <!-- Row 2: New Password & Confirm Password -->
                    <div class="form-row-2">
                        <div>
                            <label for="password" class="form-label">New Password</label>
                            <input 
                                type="password" 
                                id="password" 
                                v-model="form.password" 
                                class="form-input"
                                :class="{ 'has-error': form.errors.password }"
                                placeholder="Min 8 chars"
                            />
                            <span v-if="form.errors.password" class="form-error-msg" style="color: var(--color-red); font-size: 0.78rem; margin-top: 4px; display: block;">
                                {{ form.errors.password }}
                            </span>
                        </div>

                        <div>
                            <label for="password_confirmation" class="form-label">Confirm Password</label>
                            <input 
                                type="password" 
                                id="password_confirmation" 
                                v-model="form.password_confirmation" 
                                class="form-input"
                                placeholder="Re-enter password"
                            />
                        </div>
                    </div>

                    <!-- Form Action Button -->
                    <div class="profile-actions-footer">
                        <button 
                            type="submit" 
                            class="btn btn-primary" 
                            :disabled="form.processing"
                        >
                            {{ form.processing ? 'Saving changes...' : 'Save Changes' }}
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { useForm } from '@inertiajs/vue3';
import AppLayout from '../Layouts/AppLayout.vue';

const props = defineProps({
    user: {
        type: Object,
        required: true
    }
});

const form = useForm({
    name: props.user.name,
    email: props.user.email,
    password: '',
    password_confirmation: ''
});

const submit = () => {
    form.put('/profile', {
        preserveScroll: true,
        onSuccess: () => {
            // Reset password inputs on success
            form.password = '';
            form.password_confirmation = '';
        }
    });
};
</script>

<style scoped>
.profile-container {
    max-width: 750px;
    margin: 0 auto 80px auto;
    width: 100%;
}

.form-row-2 {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
}

.profile-actions-footer {
    display: flex;
    margin-top: 12px;
    width: 100%;
}

.profile-actions-footer .btn {
    width: 100%;
    padding: 14px 28px;
    min-height: 50px;
    font-size: 1.05rem;
    font-weight: 700;
    box-shadow: 0 4px 20px rgba(99, 102, 241, 0.4);
}

@media (max-width: 640px) {
    .form-row-2 {
        grid-template-columns: 1fr;
        gap: 14px;
    }
}
</style>
