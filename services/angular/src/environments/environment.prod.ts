import { Environment } from '@abp/ng.core';

const baseUrl = 'http://localhost:4200';

const oAuthConfig = {
  issuer: 'https://localhost:44306/',
  redirectUri: baseUrl,
  clientId: 'MonoOnAbp_App',
  responseType: 'code',
  scope: 'offline_access MonoOnAbp',
  requireHttps: true,
};

export const environment = {
  production: true,
  application: {
    baseUrl,
    name: 'MonoOnAbp',
  },
  oAuthConfig,
  apis: {
    default: {
      url: 'https://localhost:44306',
      rootNamespace: 'MonoOnAbp',
    },
    AbpAccountPublic: {
      url: oAuthConfig.issuer,
      rootNamespace: 'AbpAccountPublic',
    },
  },
  remoteEnv: {
    url: '/getEnvConfig',
    mergeStrategy: 'deepmerge'
  }
} as Environment;
