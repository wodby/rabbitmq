# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := rabbitmq
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_4.2.9-alpine := sha256:260a1a45e055e8481ca5665bc4468e94b094200f6a58f11e3be0839adf702011
BASE_IMAGE_DIGEST_4.3.8-alpine := sha256:e1fe6a0e703f0e6a94bfdeb8b2dc65e2531d721973f4b5bd52e4acc704ad019a
BASE_IMAGE_DIGEST_4.4.1-alpine := sha256:c92b338bd0ca80a8a8af2544fbeeeea09cf250bfc7c572b1d4e50b71c5b2c285

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
