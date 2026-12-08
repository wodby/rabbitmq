# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := rabbitmq
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_4.2.9-alpine := sha256:260a1a45e055e8481ca5665bc4468e94b094200f6a58f11e3be0839adf702011
BASE_IMAGE_DIGEST_4.3.8-alpine := sha256:6b700142575cacf8fbcac7d1f20911d79e4a0c211e365ecf6289436c5e8f5db2
BASE_IMAGE_DIGEST_4.4.1-alpine := sha256:c71e1fed771e837b535e8dc6f54f09b6048190b71e85003d02afc07e6542f0df

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
