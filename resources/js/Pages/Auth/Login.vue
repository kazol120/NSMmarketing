<template>
    <div class="auth-page">
        <div class="auth-card">
            <div class="auth-header">
                <div class="auth-logo"></div>
                <h2 class="auth-title">NSM MARKETING</h2>
                <p class="auth-subtitle">Sign in to report daily strategy metrics</p>
            </div>

            <form @submit.prevent="submit">
                <div class="form-group">
                    <label for="email" class="form-label">Email Address</label>
                    <input 
                        type="email" 
                        id="email" 
                        v-model="form.email" 
                        class="form-input" 
                        required 
                        autocomplete="username" 
                        placeholder="officer@nsm.com"
                    />
                    <div v-if="form.errors.email" class="text-error">
                        {{ form.errors.email }}
                    </div>
                </div>

                <div class="form-group">
                    <label for="password" class="form-label">Password</label>
                    <input 
                        type="password" 
                        id="password" 
                        v-model="form.password" 
                        class="form-input" 
                        required 
                        autocomplete="current-password" 
                        placeholder="••••••••"
                    />
                    <div v-if="form.errors.password" class="text-error">
                        {{ form.errors.password }}
                    </div>
                </div>

                <div class="form-group" style="display: flex; align-items: center; gap: 8px;">
                    <input 
                        type="checkbox" 
                        id="remember" 
                        v-model="form.remember" 
                        style="cursor: pointer; width: 16px; height: 16px; accent-color: var(--color-accent);"
                    />
                    <label for="remember" class="form-label" style="margin-bottom: 0; cursor: pointer; user-select: none;">
                        Remember this device
                    </label>
                </div>

                <button 
                    type="submit" 
                    class="btn btn-primary auth-button" 
                    :disabled="form.processing"
                >
                    {{ form.processing ? 'Signing in...' : 'Sign In' }}
                </button>
            </form>
        </div>
    </div>
</template>

<script setup>
import { useForm } from '@inertiajs/vue3';

const form = useForm({
    email: '',
    password: '',
    remember: false
});

const submit = () => {
    form.post('/login', {
        onFinish: () => form.reset('password'),
    });
};
</script>
