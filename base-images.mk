# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := rabbitmq
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_4.2.9-alpine := sha256:260a1a45e055e8481ca5665bc4468e94b094200f6a58f11e3be0839adf702011
BASE_IMAGE_DIGEST_4.3.9-alpine := sha256:b5cef7ecda13022fa9db93e2e413cb3662ef62a2e37a1980c9ae252e2a78b10d
BASE_IMAGE_DIGEST_4.4.2-alpine := sha256:43337eefeadfb4e41a3ca19fc469f0bc93db4c318438767eea89c427c1bea657

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
